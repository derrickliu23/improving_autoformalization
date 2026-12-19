import pytest

from autoformal.benchmarks.problem import Problem
from autoformal.context import context_category
from autoformal.benchmarks.subset import CATEGORIES, stratified_subset


def _pool(n_each=5):
    cats = [*CATEGORIES, "Analysis"]  # Analysis counts as Algebra
    return [Problem(id=f"{c[:3]}{i}", benchmark="demo", split="test", informal="", header="", formal_statement="", category=c)
            for c in cats for i in range(n_each)]


def test_subset_is_balanced_seeded_and_interleaved():
    s = stratified_subset(_pool(), 3, seed=0)
    assert len(s) == 12 and len({p.id for p in s}) == 12
    assert [context_category(p.category) for p in s[:4]] == ["Algebra", "Geometry", "Number Theory", "Set Theory & Combinatorics"]
    assert [p.id for p in s] == [p.id for p in stratified_subset(_pool(), 3, seed=0)]
    assert [p.id for p in s] != [p.id for p in stratified_subset(_pool(), 3, seed=1)]


def test_subset_errors_when_a_category_is_too_small():
    with pytest.raises(ValueError, match="only 5 Geometry"):
        stratified_subset(_pool(5), 6)


def test_allow_short_takes_everything_in_a_small_category():
    pool = [p for p in _pool(5) if not (context_category(p.category) == "Geometry" and p.id[-1] > "1")]  # 2 Geometry
    s = stratified_subset(pool, 4, allow_short=True)
    assert sum(context_category(p.category) == "Geometry" for p in s) == 2
    assert len(s) == 4 + 2 + 4 + 4  # the other categories still give 4 each


def test_asks_for_answer_heuristic():
    from autoformal.benchmarks.subset import asks_for_answer
    assert asks_for_answer("Find all primes p such that p + 2 is prime.")
    assert asks_for_answer("Is it possible to tile the board?")
    assert asks_for_answer("Determine with proof the smallest constant K.")
    assert not asks_for_answer("Prove that abc divides (a + b + c)^31.")
    assert not asks_for_answer("Show that there exist two numbers j, k with ...")


def test_fallback_tops_up_a_short_category_only():
    pool = [p for p in _pool(5) if not (context_category(p.category) == "Geometry" and p.id[-1] > "1")]  # 2 Geometry
    spare = [Problem(id=f"G_extra{i}", benchmark="demo", split="test", informal="", header="", formal_statement="", category="Geometry")
             for i in range(5)] + [Problem(id="A_extra", benchmark="demo", split="test", informal="", header="", formal_statement="", category="Algebra")]
    s = stratified_subset(pool, 4, fallback=spare)
    geometry = [p.id for p in s if context_category(p.category) == "Geometry"]
    assert len(s) == 16 and len(geometry) == 4
    assert sum(i.startswith("G_extra") for i in geometry) == 2 and "A_extra" not in {p.id for p in s}
