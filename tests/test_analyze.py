import pytest

pytest.importorskip("numpy")
from autoformal.eval.analyze import Run, correlations, describe, overlap, ranks  # noqa: E402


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


def test_overlap_counts_both_and_only(tmp_path):
    a = _run("A", tmp_path, {"p1": True, "p2": True, "p3": False, "p4": False})
    b = _run("B", tmp_path, {"p1": True, "p2": False, "p3": True, "p4": False})
    o = overlap(a, b, ["p1", "p2", "p3", "p4"])
    assert (o["both"], o["only A"], o["only B"]) == (1, 1, 1)
    assert o["jaccard"] == pytest.approx(1 / 3) and o["both_ids"] == "p1" and o["only_A_ids"] == "p2"
