import Mathlib

theorem rmo_2003_4 :=
  ∃! n : ℕ,
    n = (∑ k in Finset.range 17, (51 - 3*k)^2) + (∑ k in Finset.range 17, (49 - 3*k)*(50 - 3*k)) ∧
    n = 30787 :=
  by sorry
