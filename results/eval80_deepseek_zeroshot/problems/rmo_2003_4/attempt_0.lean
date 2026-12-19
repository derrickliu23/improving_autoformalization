import Mathlib

open Finset

def rmo_2003_4_set : Finset (ℕ × ℕ × ℕ) :=
  (Finset.Icc (0,0,0) (100,100,100)).filter (λ (x, y, z) => x ≤ y ∧ y ≤ z ∧ x + y + z ≤ 100)

theorem rmo_2003_4 : rmo_2003_4_set.card = 30787 := by sorry
