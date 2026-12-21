"""The full-Mathlib rescorer changes only the imports of a problem's header."""

from autoformal.benchmarks.problem import Problem
from autoformal.eval.rescore_fullmathlib import full_mathlib_header, with_full_mathlib


def test_header_imports_replaced_other_lines_kept():
    h = "import Mathlib.Data.Int.Basic\nimport Mathlib.Data.Int.DivMod\n\nopen Real Nat\nset_option maxHeartbeats 0\n"
    assert full_mathlib_header(h) == "import Mathlib\nopen Real Nat\nset_option maxHeartbeats 0\n"
    assert full_mathlib_header("import Mathlib\n") == "import Mathlib\n\n"


def test_problem_copy_keeps_statement_and_helpers():
    p = Problem(id="x", benchmark="b", split="test", informal="i", header="import Mathlib.Data.Nat.Basic\nopen Nat\n",
                formal_statement="def f (n : ℕ) : ℕ := n\n\ntheorem x (n : ℕ) : f n = n")
    q = with_full_mathlib(p)
    assert q.header.startswith("import Mathlib\n") and "open Nat" in q.header
    assert (q.shared, q.theorems, q.formal_statement) == (p.shared, p.theorems, p.formal_statement)
    assert p.header == "import Mathlib.Data.Nat.Basic\nopen Nat\n"  # the original is not modified
