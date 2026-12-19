import Mathlib

open Set

noncomputable def f (n : ℕ) : ℕ :=
  Set.ncard { (a, b, c) : ℕ × ℕ × ℕ | 1 ≤ a ∧ a ≤ b ∧ b ≤ c ∧ a + b + c = n ∧ a + b > c }

theorem inmo_2000_6 : f 1999 > f 1996 ∧ f 2000 = f 1997 := by
  sorry
