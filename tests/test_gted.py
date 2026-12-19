"""GTED tests. The offline ones check input handling; the rest need Lean and Mathlib and only run
when AUTOFORMAL_LEAN_TESTS=1 (they reuse the Lean project that BEq+ builds)."""

import os

import pytest

from autoformal.eval.gted import GTEDError, GTEDScorer, _prepare

needs_lean = pytest.mark.skipif(
    os.environ.get("AUTOFORMAL_LEAN_TESTS") != "1", reason="set AUTOFORMAL_LEAN_TESTS=1 to run Lean tests"
)

HEADER = "import Mathlib\nimport Aesop\n\nset_option maxHeartbeats 400000\n\nopen BigOperators Real Nat Rat Finset\n"
REF = "theorem t (a b : ℝ) (h₀ : a = -1) (h₁ : b = 5) : -a - b ^ 2 + 3 * (a * b) = -39"
RENAMED = "theorem u (x y : ℝ) (hx : x = -1) (hy : y = 5) : -x - y ^ 2 + 3 * (x * y) = -39"
DIFFERENT = "theorem u (x y : ℝ) (h : x < y) : x ^ 2 + y ^ 2 ≥ 2 * x * y ∧ ∃ z : ℝ, z > x + y"


def test_prepare_normalizes_input():
    header, stmt = _prepare("import Mathlib\nimport Aesop\n\n\nopen Real\n", "theorem t (x : ℕ) :\n  x = x :=")
    assert header == "import Aesop\nopen Real\n"
    assert stmt == "theorem t (x : ℕ) :   x = x := by sorry"  # newlines become spaces; runs are not squeezed


@pytest.mark.parametrize("given", ["theorem t : 1 = 1", "theorem t : 1 = 1 :=", "theorem t : 1 = 1 := by sorry"])
def test_prepare_always_ends_in_by_sorry(given):
    assert _prepare("", given)[1] == "theorem t : 1 = 1 := by sorry"


@pytest.fixture(scope="module")
def scorer():
    with GTEDScorer(num_workers=1) as s:
        yield s


@needs_lean
def test_identical_statements_score_one(scorer):
    r = scorer.similarity(HEADER, REF, HEADER, REF)
    assert r.similarity == 1.0 and r.ted == 0


@needs_lean
def test_is_symmetric_and_bounded(scorer):
    ab = scorer.similarity(HEADER, REF, HEADER, DIFFERENT)
    ba = scorer.similarity(HEADER, DIFFERENT, HEADER, REF)
    assert 0.0 <= ab.similarity < 1.0
    assert ab.similarity == pytest.approx(ba.similarity)


@needs_lean
def test_alpha_renaming_is_nearly_free(scorer):
    renamed = scorer.similarity(HEADER, REF, HEADER, RENAMED).similarity
    unrelated = scorer.similarity(HEADER, REF, HEADER, DIFFERENT).similarity
    assert renamed > 0.9 > unrelated


@needs_lean
def test_without_alpha_renaming_renaming_costs(scorer):
    scorer.alpha_rename = False
    try:
        plain = scorer.similarity(HEADER, REF, HEADER, RENAMED).similarity
    finally:
        scorer.alpha_rename = True
    assert plain < scorer.similarity(HEADER, REF, HEADER, RENAMED).similarity


@needs_lean
def test_non_typechecking_statement_is_still_scored(scorer):
    """GTED does not check that statements compile: a broken one gets a tree and a (low) score.
    Callers must filter on compilation first."""
    broken = "theorem u (x : ℝ) : x + undefined_name = 0"
    results = scorer.similarities([(HEADER, REF, HEADER, REF), (HEADER, REF, HEADER, broken)])
    assert results[0].similarity == 1.0
    assert results[1] is not None and results[1].similarity < 0.5


@needs_lean
def test_works_on_the_older_lean_version():
    """The default is Lean 4.22 (which needs `lake env` for the hover server); this checks 4.8 still works."""
    with GTEDScorer(num_workers=1, lean_env="lean-4.8") as s:
        assert s.similarity(HEADER, REF, HEADER, REF).similarity == 1.0
        assert s.similarity(HEADER, REF, HEADER, RENAMED).similarity > 0.9


@needs_lean
def test_problem_similarity_multi_theorem_averages_over_ordered_pairs():
    from autoformal.benchmarks.problem import Problem, split_lean_file

    ref = "import Mathlib\n\ntheorem a (x : ℕ) : x + 0 = x := by sorry\n\ntheorem b (x y : ℕ) : x + y = y + x := by sorry\n"
    header, stmt, flags = split_lean_file(ref)
    problem = Problem(id="m", benchmark="demo", split="test", informal="", header=header, formal_statement=stmt, flags=flags)
    with GTEDScorer(num_workers=1) as s:
        assert s.problem_similarity(problem, stmt) == 1.0
        assert s.problem_similarity(problem, "theorem a (x : ℕ) : x + 0 = x := by sorry") is None  # missing part
