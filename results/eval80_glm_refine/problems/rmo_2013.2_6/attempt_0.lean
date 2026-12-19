import Mathlib

open Finset

def T (n : ℕ) : ℕ :=
  #{S ∈ powerset (Icc 1 n) | 2 * (∑ x ∈ S, x) = ∑ i ∈ Icc 1 n, i}

theorem rmo_2013_2_6 : T 100 > T 99 := by
  sorry
