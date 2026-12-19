import Mathlib

open Finset

theorem rmo_2003_4 : Set.ncard {(x, y, z) : ℕ × ℕ × ℕ | x ≤ y ∧ y ≤ z ∧ x + y + z ≤ 100} = 30787 := by sorry
