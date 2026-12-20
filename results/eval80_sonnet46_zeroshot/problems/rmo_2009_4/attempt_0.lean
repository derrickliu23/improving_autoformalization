import Mathlib

theorem rmo_2009_4 :
    ∑ n ∈ Finset.filter (fun n : ℕ =>
      (n / 100 % 2 = 1 ∨ n / 10 % 10 % 2 = 1 ∨ n % 10 % 2 = 1) ∧
      (n / 100 % 2 = 0 ∨ n / 10 % 10 % 2 = 0 ∨ n % 10 % 2 = 0))
      (Finset.Icc 100 999), n = 370775 := by sorry
