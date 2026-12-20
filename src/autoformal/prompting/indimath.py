"""The FORMALIZE procedure of IndiMathBench (Biyani et al., 2025, Algorithm 1, Appendix C.3).

    FORMALIZE(p, Model):
        ctxt <- p.Cat.Ctxt                       # static Mathlib documentation for p's category
        f <- MODEL(p, ctxt)
        for i = 1 to 6:
            errors <- VALIDATEINLEAN(f)
            if errors is empty: break
            f <- MODEL(p, ctxt, f, PARSEERRORS(errors))
        return f

The two prompts are the paper's (C.3.1 initial generation, C.3.2 iterative refinement), verbatim, except
that the initial prompt has one added sentence (one theorem per problem or part, named after the problem id).
Without it, models sometimes wrote only `def`s or a different number of theorems, and the metrics pair
theorems by position.
What the paper leaves open, and what is chosen here:
  * Where `ctxt` goes: the paper shows no placeholder for it in the prompts. It is added as a
    documentation block between the instructions and the problem. With `context=None` this is the
    paper's zero-shot setting; with `max_rounds=0` as well, it is the plain no-feedback baseline.
  * How `f` and the feedback reach the model: as a conversation. The first user turn is the initial
    prompt, the assistant turn is the previous reply, and the next user turn is the refinement prompt.
  * The paper's loop ends after the sixth refinement without compiling the result. Here the final
    code is compiled once more so `compiled` is accurate. This adds a check, not a model call.
"""

from __future__ import annotations

import re
import time
from dataclasses import dataclass, field
from typing import Callable, Protocol

from autoformal.models import ChatModel, Message

INITIAL_PROMPT = """You are an expert at writing Lean code. Your task is to convert a natural-language informal question into a Lean 4 formalized statement only (no proofs). Work entirely from first principles and axioms -- do **not** assume or derive the proof.

Write exactly one `theorem` for the problem, named after the problem id (replace any character that is not valid in a Lean name with `_`); if the problem has several parts, state all of them in that one theorem (for example through conjunction). Helper definitions may come before the theorem. The file is compiled as is, so start it with `import Mathlib` (and any `open` lines you need, but no other imports), and end each theorem with `:= by sorry` after its complete statement.

**Output format** (and nothing else):
```lean
...
```
---
{context}Problem {id}:
{question}
{solution}"""

# The first sentence is the paper's (Appendix C.3.1); the second is ours.
SOLUTION_BLOCK = """Solution (for context - incorporate the necessary details into the theorem statement, but do **not** include a proof). This is provided so that you have the answer to help you formalize the statement containing the answer:
{solution}
"""

# The opening is the paper's (Figure 2 shows "Below is Mathlib library documentation on some relevant packages
# that you might need to use for your task. This is not an exhaustive ..."; the rest of the sentence is cut off
# there, "list." is ours).
CONTEXT_BLOCK = """Below is Mathlib library documentation on some relevant packages that you might need to use for your task. This is not an exhaustive list.

{context}
---
"""

REFINEMENT_PROMPT = """Your previous Lean formalization failed to compile. Here are the compilation errors:
{lean_error}
Please analyze these errors and provide a corrected Lean 4 formalization.
Use the following format:
<think>
[Analyze the errors and think through the corrections needed]
</think>
<answer>
```lean
[Your corrected Lean code here]
```
</answer>
Focus on:
1. Fixing syntax errors
2. Ensuring correct type annotations
3. Using proper Lean 4 syntax
4. Making sure all variables and constants are properly defined
Make sure the lean code is formatted in ```lean <code> ``` in the <answer> block properly."""

MAX_ROUNDS = 6  # "up to six iterations"
EMPTY_REPLY = "(no answer: the reply contained no text)"

_PLACEHOLDER = "[Your corrected Lean code here]"  # from the refinement prompt
_ANSWER = re.compile(r"<answer>(.*?)</answer>", re.DOTALL)
_FENCE = re.compile(r"```(?:lean4?)?[ \t]*\n(.*?)```", re.DOTALL)
_LEAN_OPEN = re.compile(r"^```lean4?[ \t]*\n", re.MULTILINE)
_BARE_FENCE = re.compile(r"^```[ \t]*$", re.MULTILINE)


class Validator(Protocol):
    def validate(self, code: str) -> list[str]: ...


def extract_lean(reply: str) -> str | None:
    """The Lean code in a model reply, taken from inside <answer> if there is one.

    The code starts after the last ```lean line. It ends at the last bare ``` line after that, not the
    first, because models sometimes put a fenced block inside a doc comment in the code. If the reply
    has no ```lean fence, the last plain ``` block is used.
    """
    # Models sometimes quote the prompt's `<answer>` template while reasoning ("the format is
    # <answer>```lean [Your corrected Lean code here]```</answer>"), so an answer block that still
    # holds the placeholder is skipped; the last real one wins, else the whole reply is searched.
    answers = [a for a in _ANSWER.findall(reply) if _PLACEHOLDER not in a]
    for scope in (*reversed(answers), reply):
        code = _code_in(scope)
        if code:
            return code
    return None


def _code_in(scope: str) -> str | None:
    parts = _LEAN_OPEN.split(scope)
    if len(parts) > 1:
        body = parts[-1]
        closes = list(_BARE_FENCE.finditer(body))
        return (body[: closes[-1].start()] if closes else body).strip() or None
    blocks = _FENCE.findall(scope)
    return blocks[-1].strip() if blocks else None


@dataclass
class Attempt:
    """One model call and the compile check of its answer."""

    index: int  # 0 = the initial generation, k = the k-th refinement
    prompt: str  # the user message sent for this attempt (the conversation before it is in earlier attempts)
    reply: str
    code: str | None
    errors: list[str]
    input_tokens: int | None
    output_tokens: int | None
    stop_reason: str | None
    model_seconds: float
    validate_seconds: float


@dataclass
class FormalizeResult:
    problem_id: str
    model: str
    code: str | None  # final Lean file, or None if the model never produced a code block
    compiled: bool  # final code compiled without errors
    rounds: int  # refinement calls made (0 = the first attempt compiled, or max_rounds was 0)
    errors: list[str]  # errors of the final code; empty when compiled
    history: list[Attempt] = field(default_factory=list)  # every attempt, in order


def formalize(
    problem_id: str,
    question: str,
    model: ChatModel,
    validator: Validator,
    *,
    context: str | None = None,
    solution: str | None = None,
    max_rounds: int = MAX_ROUNDS,
    on_attempt: Callable[[Attempt], None] | None = None,
) -> FormalizeResult:
    """Formalize one problem with compiler feedback (Algorithm 1, FORMALIZE).

    `context` is the category's documentation; `solution` is given for "solve"-type problems so the
    model can state the verifying theorem. Neither is required. `on_attempt` is called with each
    attempt as soon as it is finished, so callers can log progress before the problem is done.
    """
    prompt = INITIAL_PROMPT.format(
        id=problem_id,
        question=question,
        context=CONTEXT_BLOCK.format(context=context) if context else "",
        solution=SOLUTION_BLOCK.format(solution=solution) if solution else "",
    )
    messages = [Message("user", prompt)]
    history: list[Attempt] = []
    rounds = 0

    while True:
        t0 = time.perf_counter()
        completion = model.generate(messages)
        t1 = time.perf_counter()
        code = extract_lean(completion.text)
        errors = validator.validate(code) if code else ["no ```lean code block found in the reply"]
        attempt = Attempt(
            rounds, messages[-1].content, completion.text, code, errors,
            completion.input_tokens, completion.output_tokens, completion.stop_reason,
            t1 - t0, time.perf_counter() - t1,
        )
        history.append(attempt)
        if on_attempt:
            on_attempt(attempt)
        if not errors or rounds >= max_rounds:
            break
        rounds += 1
        # A thinking model can spend its whole output budget reasoning and return no text; APIs reject an
        # empty assistant message, so stand in a note (the error fed back already says no code was found).
        reply = completion.text if completion.text.strip() else EMPTY_REPLY
        messages += [
            Message("assistant", reply),
            Message("user", REFINEMENT_PROMPT.format(lean_error="\n".join(errors))),
        ]

    return FormalizeResult(problem_id, model.name, code, not errors, rounds, errors, history)
