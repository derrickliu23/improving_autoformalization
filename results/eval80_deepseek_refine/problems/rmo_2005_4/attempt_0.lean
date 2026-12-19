import Mathlib
open Finset List Nat

theorem rmo_2005_4 : card (filter (fun n => 15 ∣ n ∧ [5,1].isInfix (digits 10 n)) (Icc 10000 99999)) = 479 := by
  sorry
