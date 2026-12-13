import pytest

from autoformal.benchmarks import BENCHMARKS, data_dir, load_benchmark
from autoformal.benchmarks.problem import Problem, normalize_statement, split_lean_file, strip_proof


# --- strip_proof -------------------------------------------------------------

@pytest.mark.parametrize("text", [
    "theorem t (x : ℕ) : x = x :=",
    "theorem t (x : ℕ) : x = x := by",
    "theorem t (x : ℕ) : x = x := by sorry",
    "theorem t (x : ℕ) : x = x :=\n  by\n  sorry\n",
    "theorem t (x : ℕ) : x = x :=\nsorry",
])
def test_strip_proof_forms(text):
    assert strip_proof(text) == "theorem t (x : ℕ) : x = x"


def test_strip_proof_keeps_inner_assignments():
    text = "theorem t : (let y := 2; y) = 2 := by"
    assert strip_proof(text) == "theorem t : (let y := 2; y) = 2"


def test_strip_proof_rejects_real_proofs():
    assert strip_proof("theorem t : 1 = 1 := by rfl") is None


# --- split_lean_file ---------------------------------------------------------

def test_split_single_theorem():
    src = "import Mathlib\n\nopen Real\n\ntheorem t : 1 = 1 := by\n  sorry\n"
    header, stmt, flags = split_lean_file(src)
    assert header == "import Mathlib\n\nopen Real\n\n"
    assert stmt == "theorem t : 1 = 1"
    assert flags == ()


def test_split_keeps_helper_defs_in_statement():
    src = "import Mathlib\nopen Real\n\nvariable (f : ℕ → ℕ)\ndef g := 1\n\ntheorem t : g = 1 := by\n  -- proof omitted\n  sorry\n"
    header, stmt, flags = split_lean_file(src)
    assert "variable" not in header and "def g" not in header
    assert stmt.startswith("variable (f") and stmt.endswith("theorem t : g = 1")
    assert flags == ("aux_defs",)


def test_split_adds_missing_import():
    header, stmt, flags = split_lean_file("theorem t : 1 = 1 :=\nsorry")
    assert header.startswith("import Mathlib")
    assert flags == ("added_import",)


def test_split_flags_multi_and_none():
    two = "import Mathlib\ntheorem a : True := sorry\ntheorem b : True := sorry\n"
    assert "multi_theorem" in split_lean_file(two)[2]
    assert split_lean_file("import Mathlib\ndef P : Prop := True\n")[2] == ("no_theorem",)


def test_normalize_flags_answer_placeholders():
    stmt, flags = normalize_statement("abbrev sol : Set ℝ := sorry\n\ntheorem t (x : ℝ) : x ∈ sol := by")
    assert stmt == "abbrev sol : Set ℝ := sorry\n\ntheorem t (x : ℝ) : x ∈ sol"
    assert flags == ("aux_defs",)


def test_lean_source_round_trip():
    p = Problem(id="t", benchmark="x", split="test", informal="",
                header="import Mathlib\n", formal_statement="theorem t : True")
    assert p.lean_source() == "import Mathlib\n\ntheorem t : True := by sorry\n"
    assert p.lean_source("theorem u : 1 = 1", proof="rfl").endswith("theorem u : 1 = 1 := rfl\n")


# --- real data (skipped until `python -m autoformal.benchmarks download`) ---

needs_data = pytest.mark.skipif(not (data_dir() / "MANIFEST.json").exists(),
                                reason="benchmark data not downloaded")

EXPECTED = {  # (usable valid, usable test)
    "minif2f_v2c": (244, 244),
    "minif2f_v2s": (244, 244),
    "proofnet_sharp": (185, 186),
    "indimathbench": (0, 308),  # 312 minus 3 multi-theorem and 1 with no theorem
}


@needs_data
@pytest.mark.parametrize("name", BENCHMARKS)
def test_counts(name):
    valid, test = EXPECTED[name]
    assert len(load_benchmark(name, "valid")) == valid
    assert len(load_benchmark(name, "test")) == test


@needs_data
@pytest.mark.parametrize("name", BENCHMARKS)
def test_records_well_formed(name):
    problems = load_benchmark(name)
    assert len({p.id for p in problems}) == len(problems)
    for p in problems:
        assert p.informal.strip(), p.id
        assert p.header.lstrip().startswith("import"), p.id
        assert ("theorem " in p.formal_statement or "lemma " in p.formal_statement), p.id
        assert not p.formal_statement.rstrip().endswith((":=", "by", "sorry")), p.id
        if not p.formal_statement.startswith(("theorem", "lemma", "/-", "--")):
            assert "aux_defs" in p.flags, p.id
