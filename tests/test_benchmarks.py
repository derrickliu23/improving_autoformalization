import pytest

from autoformal.benchmarks import BENCHMARKS, data_dir, load_benchmark
from autoformal.benchmarks.problem import Problem, normalize_statement, split_lean_file, split_theorems, strip_proof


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
    "indimathbench": (0, 312),  # all of them: multi-theorem kept, inmo_2011_4 patched (def -> theorem)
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


# --- multi-theorem references -------------------------------------------------

MULTI = """\
variables (f : ℤ → ℤ)

-- Problem (a)
theorem a (h : f 0 = 0) :
  f 1 = 0 := 
  sorry

/-- Doc for b.
Second line at column 0. -/
def helper (n : ℕ) : ℕ := n + 1

/-- Doc for c. -/
theorem c (n : ℕ) : helper n > 0 := by
  sorry
"""


def test_split_theorems_separates_shared_parts_and_strips_proofs_and_docs():
    shared, theorems = split_theorems(MULTI)
    assert theorems == ["theorem a (h : f 0 = 0) :\n  f 1 = 0", "theorem c (n : ℕ) : helper n > 0"]
    assert shared.startswith("variables (f : ℤ → ℤ)")
    assert "def helper (n : ℕ) : ℕ := n + 1" in shared and "Doc for b." in shared
    assert "theorem" not in shared


def test_split_theorems_single_theorem_with_defs():
    shared, theorems = split_theorems("def d : ℕ := 1\n\ntheorem t : d = 1")
    assert shared == "def d : ℕ := 1" and theorems == ["theorem t : d = 1"]


def test_multi_theorem_problems_are_kept_and_give_one_part_per_theorem():
    header = "import Mathlib\n"
    text = header + "\n" + MULTI
    h, stmt, flags = split_lean_file(text)
    assert "multi_theorem" in flags
    p = Problem(id="m", benchmark="demo", split="test", informal="", header=h, formal_statement=stmt, flags=flags)
    assert p.usable
    assert p.theorems == ("theorem a (h : f 0 = 0) :\n  f 1 = 0", "theorem c (n : ℕ) : helper n > 0")
    assert p.shared.startswith("variables (f : ℤ → ℤ)") and "theorem" not in p.shared
    parts = p.parts()
    assert [t.split(" ")[1] for _, t in parts] == ["a", "c"]
    assert all("variables (f : ℤ → ℤ)" in ph and "def helper" in ph for ph, _ in parts)
    assert all(ph.startswith("import Mathlib") for ph, _ in parts)


def test_single_theorem_with_helpers_puts_them_in_the_header():
    p = Problem(id="s", benchmark="demo", split="test", informal="", header="import Mathlib\n",
                formal_statement="def d : ℕ := 1\n\ntheorem t : d = 1")
    assert p.theorems == ("theorem t : d = 1",) and p.shared == "def d : ℕ := 1"
    assert p.parts() == [("import Mathlib\n\ndef d : ℕ := 1\n", "theorem t : d = 1")]  # helpers move into the header


# --- def-statement references -------------------------------------------------

def test_def_statement_to_theorem():
    from autoformal.benchmarks.loaders import def_statement_to_theorem

    text = "import Mathlib\nnoncomputable section\n\ndef P (n : ℕ) : Prop := n = n\n\n/-- doc -/\ndef Stmt : Prop :=\n  ∀ n : ℕ, P n\n\nend\n"
    out = def_statement_to_theorem(text)
    assert "def P (n : ℕ) : Prop := n = n" in out  # helper defs stay
    assert out.endswith("theorem Stmt :\n  ∀ n : ℕ, P n\n  := by\n  sorry\n")
    assert def_statement_to_theorem("theorem t : True := by sorry") is None
    assert def_statement_to_theorem("def d : ℕ := 1") is None


@needs_data
def test_inmo_2011_4_is_loaded_as_a_theorem():
    (p,) = [q for q in load_benchmark("indimathbench") if q.id == "inmo_2011_4"]
    assert "def_to_theorem" in p.flags and p.usable
    assert "theorem IMO2011_Q4_Statement" in p.formal_statement
    assert "def IMO2011_Q4_Statement" in p.meta["original_formal"]


def test_indimathbench_problems_carry_their_informal_solutions():
    problems = load_benchmark("indimathbench")
    assert all(p.meta["informal_solutions"] for p in problems)
    (p,) = [q for q in problems if q.id == "rmo_2013.3_1"]
    assert "120" in p.meta["informal_solutions"][0]
