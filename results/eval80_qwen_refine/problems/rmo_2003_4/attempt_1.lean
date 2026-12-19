import Mathlib

open Finset

theorem rmo_2003_4 : #{(x, y, z) ∈ Icc 0 100 ×ˢ Icc 0 100 ×ˢ Icc 0 100 | x ≤ y ∧ y ≤ z ∧ x + y + z ≤ 100} = 30787 := by sorry
