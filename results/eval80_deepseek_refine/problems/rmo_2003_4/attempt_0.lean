import Mathlib

open Finset

theorem rmo_2003_4 : #((Finset.Icc 0 100 : Finset ℕ) ×ˢ (Finset.Icc 0 100 ×ˢ Finset.Icc 0 100)).filter
    (fun (x, y, z) => x ≤ y ∧ y ≤ z ∧ x + y + z ≤ 100) = 30787 := by
  sorry
