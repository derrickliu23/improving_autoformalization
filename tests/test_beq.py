"""BEq+ tests. They need Lean and Mathlib, so they only run when AUTOFORMAL_LEAN_TESTS=1
(the first run builds Mathlib, which takes a long time and several GB)."""

import os

import pytest

from autoformal.benchmarks import Problem

RUN_LEAN = os.environ.get("AUTOFORMAL_LEAN_TESTS") == "1"
needs_lean = pytest.mark.skipif(not RUN_LEAN, reason="set AUTOFORMAL_LEAN_TESTS=1 to run Lean tests")

HEADER = "import Mathlib\nimport Aesop\n\nset_option maxHeartbeats 400000\n\nopen BigOperators Real Nat Rat Finset\n"

# Simple miniF2F-v2c statements.
ALG419 = "theorem mathd_algebra_419 (a b : ℝ) (h₀ : a = -1) (h₁ : b = 5) : -a - b ^ 2 + 3 * (a * b) = -39"
ALG33 = "theorem mathd_algebra_33 (x y z : ℝ) (h₀ : x ≠ 0) (h₁ : 2 * x = 5 * y) (h₂ : 7 * y = 10 * z) : z / x = 7 / 25"
NT = "theorem numbertheory_x5neqy2p4 (x y : ℤ) : x ^ 5 ≠ y ^ 2 + 4"

EQUIVALENT = [
    pytest.param(ALG419, ALG419, id="identical"),
    pytest.param(ALG419, "theorem u (x y : ℝ) (hx : x = -1) (hy : y = 5) : -x - y ^ 2 + 3 * (x * y) = -39",
                 id="alpha-rename"),
    pytest.param(ALG33,
                 "theorem u (p q r : ℝ) (hq : 7 * q = 10 * r) (hp : p ≠ 0) (hpq : 2 * p = 5 * q) : r / p = 7 / 25",
                 id="rename+reorder-hypotheses"),
    pytest.param(NT, "theorem u (m n : ℤ) : m ^ 5 ≠ n ^ 2 + 4", id="alpha-rename-ints"),
]

NOT_EQUIVALENT = [
    pytest.param(ALG419, "theorem u (x y : ℝ) (hx : x = -1) (hy : y = 5) : -x - y ^ 2 + 3 * (x * y) = -38",
                 id="wrong-constant"),
    pytest.param(NT, "theorem u (x y : ℤ) (h : 0 < x) : x ^ 5 ≠ y ^ 2 + 4", id="extra-hypothesis"),
]


@pytest.fixture(scope="module")
def server():
    from lean_interact import AutoLeanServer

    from autoformal.lean import repl_config

    srv = AutoLeanServer(config=repl_config())
    yield srv
    srv.kill()  # stop the Lean process explicitly instead of waiting for garbage collection


@needs_lean
@pytest.mark.parametrize("s1, s2", EQUIVALENT)
def test_beq_plus_accepts_equivalent(server, s1, s2):
    from autoformal.eval import beq_plus

    assert beq_plus(s1, s2, HEADER, server=server)
    assert beq_plus(s2, s1, HEADER, server=server)  # symmetric


@needs_lean
@pytest.mark.parametrize("s1, s2", NOT_EQUIVALENT)
def test_beq_plus_rejects_inequivalent(server, s1, s2):
    from autoformal.eval import beq_plus

    assert not beq_plus(s1, s2, HEADER, server=server)


@needs_lean
def test_beq_plus_rejects_ill_typed(server):
    from autoformal.eval import beq_plus

    assert not beq_plus(ALG419, "theorem u (x : ℝ) : x + undefined_name = 0", HEADER, server=server)


@needs_lean
def test_beq_plus_problem_multi_theorem_pairs_in_order(server):
    from autoformal.benchmarks.problem import split_lean_file
    from autoformal.eval import beq_plus_problem

    ref = "import Mathlib\n\ntheorem a (x : ℕ) : x + 0 = x := by sorry\n\ntheorem b (x y : ℕ) : x + y = y + x := by sorry\n"
    header, stmt, flags = split_lean_file(ref)
    problem = Problem(id="m", benchmark="demo", split="test", informal="", header=header, formal_statement=stmt, flags=flags)
    same = "theorem p (n : ℕ) : n + 0 = n := by sorry\n\ntheorem q (m k : ℕ) : m + k = k + m := by sorry"
    swapped = "theorem q (m k : ℕ) : m + k = k + m := by sorry\n\ntheorem p (n : ℕ) : n + 0 = n := by sorry"
    assert beq_plus_problem(problem, same, server=server)
    assert not beq_plus_problem(problem, swapped, server=server)  # order is assumed to match
    assert not beq_plus_problem(problem, "theorem p (n : ℕ) : n + 0 = n := by sorry", server=server)  # missing part


@needs_lean
def test_beq_plus_problem(server):
    from autoformal.eval import beq_plus_problem

    problem = Problem(id="p", benchmark="demo", split="test", informal="", header=HEADER, formal_statement=ALG419)
    renamed = "theorem u (x y : ℝ) (hx : x = -1) (hy : y = 5) : -x - y ^ 2 + 3 * (x * y) = -39"
    assert beq_plus_problem(problem, renamed, server=server)


@needs_lean
def test_beql_alpha_rename(server):
    from autoformal.eval import beql

    assert beql(NT, "theorem u (m n : ℤ) : m ^ 5 ≠ n ^ 2 + 4", HEADER, server=server)


@needs_lean
def test_beq_plus_on_the_authors_lean_version():
    from lean_interact import AutoLeanServer

    from autoformal.eval import beq_plus
    from autoformal.lean import repl_config

    srv = AutoLeanServer(config=repl_config("lean-4.8"))
    try:
        assert beq_plus(ALG419, EQUIVALENT[1].values[1], HEADER, server=srv)
        assert not beq_plus(ALG419, NOT_EQUIVALENT[0].values[1], HEADER, server=srv)
    finally:
        srv.kill()


@needs_lean
def test_beq_plus_problem_with_a_helper_the_reference_also_declares(server):
    """Without renaming, the model's `def f` is a redeclaration that Lean rejects, so its statement silently
    uses the reference's `f`: a model whose own `f` is 0 would get a wrong True."""
    from autoformal.benchmarks.problem import split_lean_file
    from autoformal.eval import beq_plus_problem

    ref = "import Mathlib\n\ndef f (n : ℕ) : ℕ := n + 1\n\ntheorem t (n : ℕ) : 0 < f n := by sorry\n"
    header, stmt, flags = split_lean_file(ref)
    problem = Problem(id="c", benchmark="demo", split="test", informal="", header=header, formal_statement=stmt, flags=flags)
    wrong = "def f (n : ℕ) : ℕ := 0\n\ntheorem u (n : ℕ) : 0 < f n := by sorry"  # same text, but its own f is 0
    right = "def f (n : ℕ) : ℕ := n + 1\n\ntheorem u (n : ℕ) : 0 < f n := by sorry"
    assert not beq_plus_problem(problem, wrong, server=server)
    assert beq_plus_problem(problem, right, server=server)
