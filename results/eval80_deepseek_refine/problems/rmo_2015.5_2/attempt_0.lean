import Mathlib

open Finset

theorem rmo_2015_5_2 : #({n ∈ Icc 100 999 | 5 ∈ Nat.digits 10 n ∧ ((Nat.digits 10 n).filter (fun d => d = 3)).length ≤ 1}) = 249 := by
  sorry
