"""Named Lean + Mathlib environments, so each benchmark can be compiled where it was written.

A metric or harness takes a `LeanREPLConfig`; `repl_config(name)` builds the one for a named
environment. The first use of each environment downloads Lean and Mathlib and builds a project
(several GB), cached by LeanInteract.
"""

from __future__ import annotations

from dataclasses import dataclass

from lean_interact import LeanREPLConfig
from lean_interact.project import LeanRequire, TempRequireProject

MATHLIB_GIT = "https://github.com/leanprover-community/mathlib4.git"


@dataclass(frozen=True)
class LeanEnv:
    lean_version: str
    mathlib_rev: str | None  # a commit/tag; None = the Mathlib release matching lean_version
    source: str  # where the choice comes from


ENVIRONMENTS: dict[str, LeanEnv] = {
    # IndiMathBench, appendix C: "Lean theorem prover, version 4.22", Mathlib at this commit.
    # That commit's own lean-toolchain is v4.22.0-rc3, so the project is pinned to match it.
    # This is the default: generation, compile checks, BEq+ and GTED all run here.
    "lean-4.22": LeanEnv(
        "v4.22.0-rc3", "f858fcc3b49c546705ba7d79c58217e85aaa5f0e", "IndiMathBench paper, appendix C"
    ),
    # The version the BEq+ authors validated the metric on (their example script). Mathlib is too
    # old for most IndiMathBench references; use it only to reproduce the BEq+ authors' setup.
    "lean-4.8": LeanEnv("v4.8.0", None, "BEq+ reference script (Poiroux et al.)"),
}
DEFAULT_ENV = "lean-4.22"


def repl_config(name: str = DEFAULT_ENV, verbose: bool = False) -> LeanREPLConfig:
    if name not in ENVIRONMENTS:
        raise KeyError(f"unknown Lean environment {name!r}; choose from {', '.join(ENVIRONMENTS)}")
    env = ENVIRONMENTS[name]
    require = LeanRequire("mathlib", MATHLIB_GIT, env.mathlib_rev) if env.mathlib_rev else "mathlib"
    return LeanREPLConfig(project=TempRequireProject(lean_version=env.lean_version, require=require), verbose=verbose)
