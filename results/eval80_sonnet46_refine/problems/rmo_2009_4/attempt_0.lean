import Mathlib

open Finset

theorem rmo_2009_4 :
    ∑ n ∈ (Icc 100 999 : Finset ℕ).filter (fun n =>
      (∃ d ∈ Nat.digits 10 n, d % 2 = 1) ∧ (∃ d ∈ Nat.digits 10 n, d % 2 = 0)), n = 370775 := by
  sorry
