import Mathlib

open Finset

theorem rmo_2013_3_1 :
    (Finset.Ico (10 ^ 7) (10 ^ 8)).filter (fun n => (Nat.digits 10 n).sum = 4)).card = 120 := by sorry
