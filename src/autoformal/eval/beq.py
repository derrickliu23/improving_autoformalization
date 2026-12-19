"""BEqL and BEq+ equivalence metrics (Poiroux et al., 2025).

Two Lean statements are judged equivalent if each can be proved from the other
using a fixed battery of tactics (no LLM involved). Soundness: a `True` result
means Lean checked both directions. `False` only means no proof was found.

This is a port of the reference implementation, which ships as an example
script in the LeanInteract repository (`examples/beq_plus.py`, MIT license,
https://github.com/augustepoiroux/LeanInteract) rather than as a library
function. The proof-search logic is unchanged. Changes from the original:
  * the Lean project/version comes from `autoformal.lean.repl_config` (default `lean-4.22`;
    the BEq+ authors validated on `lean-4.8`, also available);
  * an already-running `AutoLeanServer` can be passed in, so a batch of checks
    does not boot Lean and import Mathlib once per pair;
  * output goes through `rich` only when `verbose=True`.

Citation:
    Poiroux, Weiss, Kuncak, Bosselut. "Improving Autoformalization using Type
    Checking" / "Reliable Evaluation and Benchmarks for Statement
    Autoformalization". arXiv:2406.07222.
"""

from __future__ import annotations

import json
from typing import TYPE_CHECKING

from lean_interact import AutoLeanServer, Command, LeanREPLConfig
from lean_interact.interface import (
    CommandResponse,
    LeanError,
    Pos,
    message_intersects_code,
)
from lean_interact.utils import (
    clean_last_theorem_string,
    indent_code,
    split_conclusion,
)
from rich.console import Console
from rich.syntax import Syntax

from autoformal.lean.environments import repl_config as default_repl_config

if TYPE_CHECKING:
    from autoformal.benchmarks import Problem

console = Console()
DEFAULT_TIMEOUT = 60


def extract_exact_proof(lean_output: CommandResponse, proof_start_line: int | None = None) -> str | None:
    # check only the messages intersecting the proof
    start = Pos(line=proof_start_line, column=0) if proof_start_line else None
    for message in lean_output.messages:
        if message_intersects_code(message, start, None):
            if message.severity == "error":
                return None
            if message.severity == "info" and message.data.startswith("Try this:"):
                return message.data.split("Try this:")[1].strip()
    return None


def check_proof_sub(
    server: AutoLeanServer,
    formal_code: str,
    context_env: int,
    formal_2_start_line: int,
    proof: str,
    timeout: int,
    indent_level: int = 2,
) -> str | None:
    """Run `formal_code` followed by `proof`; return the proof if Lean accepts it, else None."""
    prepended = "\nintros\nsymm_saturate\n"
    try:
        lean_output = server.run(
            Command(
                cmd=formal_code + indent_code(prepended + proof, indent_level),
                env=context_env,
            ),
            timeout=timeout,
        )
        if isinstance(lean_output, LeanError):
            return None
        if proof == "sorry":
            if lean_output.lean_code_is_valid(start_pos=Pos(line=formal_2_start_line, column=0)):
                return proof
            return None

        if lean_output.lean_code_is_valid(start_pos=Pos(line=formal_2_start_line, column=0), allow_sorry=False):
            if proof == "exact?":
                return extract_exact_proof(lean_output, proof_start_line=formal_2_start_line)
            return proof
    except TimeoutError:
        pass
    except (ConnectionAbortedError, json.JSONDecodeError) as e:
        console.log(f"Error during proof checking: {e}")
    return None


def _open_context(
    repl_config: LeanREPLConfig | None, server: AutoLeanServer | None, src_header: str
) -> tuple[AutoLeanServer, int]:
    if server is None:
        server = AutoLeanServer(config=repl_config or default_repl_config())
    context_run = server.run(Command(cmd=src_header), add_to_session_cache=True)
    if not isinstance(context_run, CommandResponse):
        raise RuntimeError(f"Lean could not process the header: {context_run}")
    return server, context_run.env


def beql(
    formalization_1: str,
    formalization_2: str,
    src_header: str,
    repl_config: LeanREPLConfig | None = None,
    timeout_per_proof: int = DEFAULT_TIMEOUT,
    verbose: bool = False,
    server: AutoLeanServer | None = None,
) -> bool:
    """BEq_L: each direction must be closed by `exact?` using the other theorem.

    Formalizations are theorem statements, with or without a trailing `:=`.
    """
    server, context_env = _open_context(repl_config, server, src_header)

    base_thm_name = "base_theorem"
    reformulated_thm_name = "reformulated_theorem"

    res = [False, False]
    for i, (base_thm, reform_thm) in enumerate(
        [(formalization_1, formalization_2), (formalization_2, formalization_1)]
    ):
        if verbose:
            console.print(f"=====\nChecking {'1 -> 2' if i == 0 else '2 -> 1'}")
        try:
            formal_1_code = clean_last_theorem_string(base_thm, base_thm_name, add_sorry=True) + "\n\n"
            formal_2_start_line = formal_1_code.count("\n") + 1
            formal_2_code = f"{clean_last_theorem_string(reform_thm, reformulated_thm_name, add_sorry=False)} := by"
        except ValueError:
            if verbose:
                console.print("Invalid theorems encountered, skipping this pair.")
            break

        formal_code = formal_1_code + formal_2_code
        # Preliminary check to ensure the formalization is well-typed.
        if check_proof_sub(server, formal_code, context_env, formal_2_start_line, "sorry", timeout_per_proof) is None:
            if verbose:
                console.print("Ill-typed formalization encountered, skipping this pair.")
            break

        proof_exact = check_proof_sub(
            server, formal_code, context_env, formal_2_start_line, "exact?", timeout_per_proof
        )
        if proof_exact and base_thm_name in proof_exact:
            res[i] = True
            if verbose:
                console.print("Proof exact")
                console.print(Syntax(proof_exact, "lean4"))
        else:
            break

    return res[0] and res[1]


def beq_plus(
    formalization_1: str,
    formalization_2: str,
    src_header: str,
    repl_config: LeanREPLConfig | None = None,
    timeout_per_proof: int = DEFAULT_TIMEOUT,
    verbose: bool = False,
    server: AutoLeanServer | None = None,
) -> bool:
    """BEq+: BEq_L plus `apply`, `have`, and `convert` proof strategies.

    Args:
        formalization_1, formalization_2: theorem statements, with or without a trailing `:=`.
        src_header: Lean header (imports, `open`s) shared by both.
        repl_config: Lean project to run in; defaults to the default Lean environment.
        timeout_per_proof: seconds allowed per proof attempt.
        server: reuse a running server instead of starting one for this call.

    Returns:
        True if both directions were proved; False otherwise (including ill-typed input).
    """
    server, context_env = _open_context(repl_config, server, src_header)

    base_thm_name = "base_theorem"
    reformulated_thm_name = "reformulated_theorem"

    def prove_all(tactics: list[str]) -> str:
        prove_independent = " ; ".join([f"(all_goals try {t})" for t in tactics])
        prove_combined = "all_goals (" + " ; ".join([f"(try {t})" for t in tactics]) + ")"
        return "all_goals intros\nfirst | (" + prove_independent + ") | (" + prove_combined + ")"

    solver_tactics_apply = ["tauto", "simp_all_arith!", "noncomm_ring", "exact?"]
    solver_tactics_have = ["tauto", "simp_all_arith!", "exact? using this"]
    proof_all_apply = prove_all(solver_tactics_apply)
    proof_all_have = prove_all(solver_tactics_have)

    res = [False, False]
    for i, (base_thm, reform_thm) in enumerate(
        [(formalization_1, formalization_2), (formalization_2, formalization_1)]
    ):
        if verbose:
            console.print(f"=====\nChecking {'1 -> 2' if i == 0 else '2 -> 1'}")
        try:
            formal_1_code = clean_last_theorem_string(base_thm, base_thm_name, add_sorry=True) + "\n\n"
            formal_2_start_line = formal_1_code.count("\n") + 1
            formal_2_code = f"{clean_last_theorem_string(reform_thm, reformulated_thm_name, add_sorry=False)} := by"
        except ValueError:
            if verbose:
                console.print("Invalid theorem encountered, skipping this pair.")
            break

        formal_code = formal_1_code + formal_2_code
        if check_proof_sub(server, formal_code, context_env, formal_2_start_line, "sorry", timeout_per_proof) is None:
            if verbose:
                console.print("Ill-typed formalization encountered, skipping this pair.")
            break

        # 1. Use BEqL
        proof_exact = check_proof_sub(
            server, formal_code, context_env, formal_2_start_line, "exact?", timeout_per_proof
        )
        if proof_exact and base_thm_name in proof_exact:
            res[i] = True
            if verbose:
                console.print("Proof exact")
                console.print(Syntax(proof_exact, "lean4"))
            continue

        # 2. try to apply the base theorem directly
        proof_apply = check_proof_sub(
            server,
            formal_code,
            context_env,
            formal_2_start_line,
            f"apply {base_thm_name}\n" + proof_all_apply,
            timeout_per_proof,
        )
        if proof_apply:
            res[i] = True
            if verbose:
                console.print("Proof apply")
                console.print(Syntax(proof_apply, "lean4"))
            continue

        # 3. try to add the conclusion of the base theorem as hypothesis
        # sanity check: if we can prove `reform_thm` using a tactic in `solver_tactics_have` without introducing the hypothesis,
        # then we should skip this `have` step as it may introduce a false positive
        # drawback of `have` strategy: variable names/types must match exactly
        provable_without_have = False
        try:
            res_without_have = server.run(
                Command(cmd=formal_code + proof_all_have, env=context_env), timeout=timeout_per_proof
            )
            if isinstance(res_without_have, CommandResponse):
                provable_without_have = res_without_have.lean_code_is_valid(allow_sorry=False)
        except TimeoutError:
            pass
        except (ConnectionAbortedError, json.JSONDecodeError) as e:
            console.log(f"Error during proof checking: {e}")

        if not provable_without_have:
            idx_conclusion = split_conclusion(formal_1_code)
            if idx_conclusion:
                idx_end_conclusion = formal_1_code.rfind(":=")
                conclusion = formal_1_code[idx_conclusion:idx_end_conclusion].strip()
                have_stmt_proof = (
                    f"have {conclusion} := by\n"
                    + indent_code(f"apply_rules [{base_thm_name}]\n" + proof_all_apply, 2)
                    + "\n"
                )
                proof_have = check_proof_sub(
                    server,
                    formal_code,
                    context_env,
                    formal_2_start_line,
                    have_stmt_proof + proof_all_have,
                    timeout_per_proof,
                )
                if proof_have:
                    res[i] = True
                    if verbose:
                        console.print("Proof have")
                        console.print(Syntax(proof_have, "lean4"))
                    continue

        # 4. try to apply the base theorem with some tolerance on the differences in the conclusion
        for max_step in range(0, 5):
            proof_convert = check_proof_sub(
                server,
                formal_code,
                context_env,
                formal_2_start_line,
                f"convert (config := .unfoldSameFun) {base_thm_name} using {max_step}\n" + proof_all_apply,
                timeout_per_proof,
            )
            if proof_convert:
                res[i] = True
                if verbose:
                    console.print("Proof convert")
                    console.print(Syntax(proof_convert, "lean4"))
                break

        if not res[i]:
            break

    return res[0] and res[1]


def beq_plus_problem(
    problem: Problem,
    prediction: str,
    repl_config: LeanREPLConfig | None = None,
    timeout_per_proof: int = DEFAULT_TIMEOUT,
    verbose: bool = False,
    server: AutoLeanServer | None = None,
    prediction_header: str = "",
) -> bool:
    """BEq+ of a model's `prediction` statement against a benchmark problem's reference.

    For a multi-theorem reference the prediction's theorems are matched to the reference's in
    order (see `autoformal.eval.pairs`) and every pair must be proved equivalent; a different
    number of theorems is a failure. Non-theorem parts are copied into the header of each pair.
    `prediction_header` is the model file's own header: its `open`/`set_option` lines are added to the
    problem's header (its imports are ignored), since its statement may depend on them. Helper
    definitions that the model's file declares under a name the reference's helpers also use are handled by
    renaming the reference's copy (`without_collisions`), since both sets of helpers share one header.
    """
    from .pairs import paired_theorems, without_collisions

    pairs = paired_theorems(problem, prediction, prediction_header)
    if pairs is None:
        return False
    pairs = [without_collisions(p) for p in pairs]
    if server is None and len(pairs) > 1:
        server = AutoLeanServer(config=repl_config or default_repl_config())  # one Lean process for all parts
    return all(
        beq_plus(
            pair.ref_statement,
            pair.pred_statement,
            pair.joint_header,
            repl_config=repl_config,
            timeout_per_proof=timeout_per_proof,
            verbose=verbose,
            server=server,
        )
        for pair in pairs
    )
