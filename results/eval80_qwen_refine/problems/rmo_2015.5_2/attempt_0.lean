import Mathlib

open Finset

/-- The number of 3-digit numbers (from 100 to 999) that contain at least one digit '5'
and contain the digit '3' at most once. -/
theorem rmo_2015_5_2 : #{n ∈ (Icc 100 999 : Finset ℕ) | (∃ d ∈ Nat.digits 10 n, d = 5) ∧ ((Nat.digits 10 n).countP (· = 3) ≤ 1)} = 249 := by sorry
