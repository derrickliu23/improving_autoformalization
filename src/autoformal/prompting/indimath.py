"""The FORMALIZE procedure of IndiMathBench (Biyani et al., 2025, Algorithm 1, Appendix C.3).

    FORMALIZE(p, Model):
        ctxt <- p.Cat.Ctxt                       # static Mathlib documentation for p's category
        f <- MODEL(p, ctxt)
        for i = 1 to 6:
            errors <- VALIDATEINLEAN(f)
            if errors is empty: break
            f <- MODEL(p, ctxt, f, PARSEERRORS(errors))
        return f

The two prompts are the paper's (C.3.1 initial generation, C.3.2 iterative refinement), verbatim.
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
from dataclasses import dataclass, field
from typing import Protocol

from autoformal.models import ChatModel, Message

INITIAL_PROMPT = """You are an expert at writing Lean code. Your task is to convert a natural-language informal question into a Lean 4 formalized statement only (no proofs). Work entirely from first principles and axioms -- do **not** assume or derive the proof.

**Output format** (and nothing else):
```lean
...
```
---
{context}Problem {id}:
{question}
{solution}"""

SOLUTION_BLOCK = """Solution (for context - incorporate the necessary details into the theorem statement, but do **not** include a proof):
{solution}
"""

CONTEXT_BLOCK = """Reference documentation (Mathlib imports, notation and examples relevant to this problem):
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

_ANSWER = re.compile(r"<answer>(.*?)</answer>", re.DOTALL)
_FENCE = re.compile(r"```(?:lean4?)?[ \t]*\n(.*?)```", re.DOTALL)


class Validator(Protocol):
    def validate(self, code: str) -> list[str]: ...


def extract_lean(reply: str) -> str | None:
    """The Lean code in a model reply: the last fenced block, inside <answer> if there is one."""
    answers = _ANSWER.findall(reply)
    scope = answers[-1] if answers else reply
    blocks = _FENCE.findall(scope)
    return blocks[-1].strip() if blocks else None


@dataclass
class FormalizeResult:
    problem_id: str
    model: str
    code: str | None  # final Lean file, or None if the model never produced a code block
    compiled: bool  # final code compiled without errors
    rounds: int  # refinement calls made (0 = the first attempt compiled, or max_rounds was 0)
    errors: list[str]  # errors of the final code; empty when compiled
    history: list[dict] = field(default_factory=list)  # every attempt: {"reply", "code", "errors"}


def formalize(
    problem_id: str,
    question: str,
    model: ChatModel,
    validator: Validator,
    *,
    context: str | None = None,
    solution: str | None = None,
    max_rounds: int = MAX_ROUNDS,
) -> FormalizeResult:
    """Formalize one problem with compiler feedback (Algorithm 1, FORMALIZE).

    `context` is the category's documentation; `solution` is given for "solve"-type problems so the
    model can state the verifying theorem. Neither is required.
    """
    prompt = INITIAL_PROMPT.format(
        id=problem_id,
        question=question,
        context=CONTEXT_BLOCK.format(context=context) if context else "",
        solution=SOLUTION_BLOCK.format(solution=solution) if solution else "",
    )
    messages = [Message("user", prompt)]
    history: list[dict] = []
    rounds = 0

    while True:
        reply = model.generate(messages)
        code = extract_lean(reply)
        errors = validator.validate(code) if code else ["no ```lean code block found in the reply"]
        history.append({"reply": reply, "code": code, "errors": errors})
        if not errors or rounds >= max_rounds:
            break
        rounds += 1
        messages += [Message("assistant", reply), Message("user", REFINEMENT_PROMPT.format(lean_error="\n".join(errors)))]

    return FormalizeResult(problem_id, model.name, code, not errors, rounds, errors, history)
