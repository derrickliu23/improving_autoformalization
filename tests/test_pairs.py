from autoformal.benchmarks.problem import Problem, split_lean_file
from autoformal.eval.pairs import paired_theorems

REF_FILE = """import Mathlib

variable (f : ℤ → ℤ)

theorem a (h : f 0 = 0) : f 1 = 0 := by
  sorry

theorem b (h : f 0 = 1) : f 1 = 1 := by
  sorry
"""


def _problem(code=REF_FILE):
    header, statement, flags = split_lean_file(code)
    return Problem(id="m", benchmark="demo", split="test", informal="", header=header,
                   formal_statement=statement, flags=flags)


def test_pairs_match_theorems_by_position_and_copy_shared_parts_into_headers():
    pred = "variable (g : ℤ → ℤ)\n\ntheorem x (h : g 0 = 0) : g 1 = 0 := by sorry\n\ntheorem y (h : g 0 = 1) : g 1 = 1 := by sorry"
    pairs = paired_theorems(_problem(), pred)
    assert [p.ref_statement.split(" ")[1] for p in pairs] == ["a", "b"]
    assert [p.pred_statement.split(" ")[1] for p in pairs] == ["x", "y"]
    for p in pairs:
        assert "variable (f : ℤ → ℤ)" in p.ref_header and "variable (g" not in p.ref_header
        assert "variable (g : ℤ → ℤ)" in p.pred_header
        assert "variable (f" in p.joint_header and "variable (g" in p.joint_header
        assert p.joint_header.startswith("import Mathlib")


def test_different_theorem_count_cannot_be_paired():
    assert paired_theorems(_problem(), "theorem x : True := by sorry") is None


def test_single_theorem_problem_passes_prediction_through():
    problem = _problem("import Mathlib\n\ntheorem t : 1 = 1 := by sorry\n")
    (pair,) = paired_theorems(problem, "theorem u : 2 = 2")
    assert pair.pred_statement == "theorem u : 2 = 2" and pair.ref_statement == "theorem t : 1 = 1"
    assert pair.joint_header == problem.header


def test_helpers_go_to_the_headers_so_metrics_compare_theorems_only():
    problem = _problem("import Mathlib\nopen Nat\n\ndef d : ℕ := 1\n\ntheorem t : d = 1 := by sorry\n")
    pred = "def e : ℕ := 1\n\nlemma helper : True := trivial\n\ntheorem u : e = 1 := by sorry"
    (pair,) = paired_theorems(problem, pred, "import Mathlib\nopen Nat\nopen Real\n")  # the model's own header
    assert pair.ref_statement == "theorem t : d = 1" and pair.pred_statement == "theorem u : e = 1"  # last theorem
    assert "def d : ℕ := 1" in pair.ref_header and "def e" not in pair.ref_header
    assert "def e : ℕ := 1" in pair.pred_header and "open Real" in pair.joint_header
    assert pair.pred_opens == "open Real" and pair.joint_header.count("open Nat") == 1  # `open Nat` is already in the problem's header


# --- helper-name collisions ---------------------------------------------------------------------

from autoformal.eval.pairs import declared_names, rename_identifier, without_collisions


def test_declared_names_lists_helper_declarations():
    shared = "variable (n : ℕ)\n\ndef f (n : ℕ) : ℕ := n\n\nnoncomputable def g : ℕ := 1\n\nstructure S where\n  x : ℕ\n\n@[simp] abbrev h := 2\n\ninstance : Inhabited S := ⟨⟨0⟩⟩\n"
    assert declared_names(shared) == {"f", "g", "S", "h"}


def test_rename_identifier_only_touches_whole_identifiers():
    code = "def f (n : ℕ) := f1 n + Nat.f n + x.f + f' n + f n + S.f"
    assert rename_identifier(code, "f", "F") == "def F (n : ℕ) := f1 n + Nat.f n + x.f + f' n + F n + S.f"
    assert rename_identifier("S.mk 1 : S", "S", "T") == "T.mk 1 : T"


def test_without_collisions_renames_only_the_references_clashing_helpers():
    ref = "import Mathlib\n\ndef f (n : ℕ) : ℕ := n + 1\n\ndef g (n : ℕ) : ℕ := f n\n\ntheorem t (n : ℕ) : g n > f n - 1 := by sorry\n"
    problem = _problem(ref)
    pred = "def f (n : ℕ) : ℕ := n + 1\n\ntheorem u (n : ℕ) : 0 < f n := by sorry"
    (pair,) = paired_theorems(problem, pred)
    fixed = without_collisions(pair)
    assert "def f__ref (n : ℕ) : ℕ := n + 1" in fixed.ref_shared
    assert "def g (n : ℕ) : ℕ := f__ref n" in fixed.ref_shared  # g does not clash, but its body follows the rename
    assert "g n > f__ref n - 1" in fixed.ref_statement
    assert fixed.pred_shared == pair.pred_shared and fixed.pred_statement == pair.pred_statement
    assert "def f (n" in fixed.joint_header and "def f__ref (n" in fixed.joint_header


def test_without_collisions_leaves_a_pair_alone_when_nothing_clashes():
    problem = _problem("import Mathlib\n\ndef f (n : ℕ) : ℕ := n\n\ntheorem t (n : ℕ) : f n = n := by sorry\n")
    (pair,) = paired_theorems(problem, "def k (n : ℕ) : ℕ := n\n\ntheorem u (n : ℕ) : k n = n := by sorry")
    assert without_collisions(pair) == pair
