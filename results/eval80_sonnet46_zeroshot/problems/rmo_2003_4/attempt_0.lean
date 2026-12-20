import Mathlib

theorem rmo_2003_4 :
    (Finset.filter (fun xyz : ℕ × ℕ × ℕ =>
      xyz.1 ≤ xyz.2.1 ∧ xyz.2.1 ≤ xyz.2.2 ∧ xyz.1 + xyz.2.1 + xyz.2.2 ≤ 100)
      (Finset.range 101 ×ˢ (Finset.range 101 ×ˢ Finset.range 101))).card = 30787 := by sorry
