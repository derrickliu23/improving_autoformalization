import Mathlib

open Finset

def T (n : ℕ) : ℕ :=
  #{S ∈ (Icc 1 n).powerset | ∑ k ∈ S, k = n * (n + 1) / 4}

theorem rmo_2013_2_6 : T 99 < T 100 := by sorry
