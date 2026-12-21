import pytest

pytest.importorskip("numpy")
from autoformal.eval.analyze import Run, correlations, describe, intersections, ranks, summary_table, venn_regions  # noqa: E402


def test_ranks_average_ties():
    import numpy as np

    assert ranks(np.array([10.0, 20.0, 20.0, 30.0])).tolist() == [1.0, 2.5, 2.5, 4.0]


def test_correlations_perfect_and_degenerate():
    assert correlations([1, 2, 3, 4], [2, 4, 6, 8])["pearson"] == pytest.approx(1.0)
    assert correlations([1, 2, 3, 4], [1, 4, 9, 16])["spearman"] == pytest.approx(1.0)
    assert correlations([1, 2, 3, 4], [-1, -2, -3, -4])["pearson"] == pytest.approx(-1.0)
    assert correlations([1, 1, 1], [1, 2, 3])["pearson"] == ""  # no variance
    assert correlations([1, 2], [1, 2])["pearson"] == ""  # too few points


def test_describe():
    d = describe([0.0, 1.0, 0.5])
    assert d["n"] == 3 and d["mean"] == pytest.approx(0.5) and d["median"] == pytest.approx(0.5)
    assert describe([])["n"] == 0


def _run(label, tmp_path, beq):
    d = tmp_path / label
    d.mkdir()
    (d / "results.jsonl").write_text("".join(f'{{"problem_id": "{i}", "compiled": true}}\n' for i in beq))
    (d / "eval.jsonl").write_text("".join(f'{{"problem_id": "{i}", "beq_plus": {str(v).lower()}, "gted": 0.5}}\n' for i, v in beq.items()))
    return Run(label, d)


def test_venn_regions(tmp_path):
    a = _run("A", tmp_path, {"p1": True, "p2": True, "p3": False, "p4": True})
    b = _run("B", tmp_path, {"p1": True, "p2": False, "p3": True, "p4": False})
    c = _run("C", tmp_path, {"p1": True, "p2": False, "p3": False, "p4": False})
    rows = {r["mask"]: r for r in venn_regions([a, b, c], ["p1", "p2", "p3", "p4"])}
    assert rows["111"]["ids"] == "p1" and rows["100"]["ids"] == "p2 p4" and rows["010"]["ids"] == "p3"
    assert sum(r["n"] for r in rows.values()) == 4 and rows["110"]["n"] == 0 and rows["100"]["region"] == "only A"


def test_summary_table(tmp_path):
    a = _run("A", tmp_path, {"p1": True, "p2": False, "p3": False})
    row = summary_table([a], ["p1", "p2", "p3", "p4"])[0]  # p4 was never run: not compiled, no GTED
    assert row["BEq+ (4)"] == 1 and row["Compile (4)"] == 3 and row["GTED mean (over compiled)"] == 0.5 and row["GTED > 0.9"] == 0


def test_intersections_exact_combinations(tmp_path):
    a = _run("A", tmp_path, {"p1": True, "p2": True, "p3": False, "p4": True})
    b = _run("B", tmp_path, {"p1": True, "p2": False, "p3": True, "p4": False})
    c = _run("C", tmp_path, {"p1": True, "p2": False, "p3": False, "p4": False})
    rows = {r["runs"]: r for r in intersections([a, b, c], ["p1", "p2", "p3", "p4", "p5"])}  # p5: nobody
    assert rows["A + B + C"]["ids"] == "p1" and rows["A"]["ids"] == "p2 p4" and rows["B"]["ids"] == "p3"
    assert sum(r["n"] for r in rows.values()) == 4 and "A + C" not in rows  # empty combinations are left out
