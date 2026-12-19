from pathlib import Path

from autoformal.benchmarks.problem import Problem
from autoformal.context import context_category
from autoformal.context.prepare import render_prompts, sample_ids


def _problems():
    cats = ["Geometry"] * 8 + ["Algebra"] * 4 + ["Analysis"]
    return [Problem(id=f"p{i}", benchmark="demo", split="test", informal=f"q{i}", header="", formal_statement="", category=c)
            for i, c in enumerate(cats)]


def test_sample_is_a_seeded_quarter_per_category_and_folds_analysis_into_algebra():
    s = sample_ids(_problems(), seed=0)
    assert set(s) == {"Geometry", "Algebra"}
    assert len(s["Geometry"]) == 2 and len(s["Algebra"]) == 1  # round(.25 * 8), round(.25 * 5)
    assert s == sample_ids(_problems(), seed=0) and s != sample_ids(_problems(), seed=1)
    assert context_category("Analysis") == "Algebra" and context_category("Geometry") == "Geometry"


def test_prompts_are_filled_in_and_point_at_the_working_directory():
    system, user = render_prompts("Set Theory & Combinatorics", ["A  box\ncontains x."], Path("/work/set"))
    assert "/work/set/set_theory_combinatorics.md" in system and "final_submit" not in system
    assert "{" not in system.replace("{n}", "")  # no unfilled placeholders
    assert "**Set Theory & Combinatorics**" in user and "- A box contains x." in user
    assert "Your working directory is /work/set." in user


def test_check_finds_modules_that_do_not_exist(tmp_path):
    from autoformal.context.check import missing_modules, modules

    (tmp_path / "Mathlib" / "Data").mkdir(parents=True)
    (tmp_path / "Mathlib" / "Data" / "Real.lean").write_text("")
    text = "use `Mathlib.Data.Real` or `Mathlib.Data.Missing`; the directory Mathlib.Data is fine too"
    assert modules(text) == ["Mathlib.Data", "Mathlib.Data.Missing", "Mathlib.Data.Real"]
    assert missing_modules(text, tmp_path) == ["Mathlib.Data.Missing"]
