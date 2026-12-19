import Mathlib

open Finset

theorem rmo_2003_4 : ∑ x in range 101, ∑ y in range 101, ∑ z in range 101,
    (if x ≤ y ∧ y ≤ z ∧ x + y + z ≤ 100 then 1 else 0) = 30787 := by
  sorry
