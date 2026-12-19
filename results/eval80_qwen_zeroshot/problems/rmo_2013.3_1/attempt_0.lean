import Mathlib

theorem rmo_2013_3_1 := by
  let eight_digit_count := 
    -- Count the number of 8-tuples (a1, ..., a8) where a1 >= 1, each ai is a digit (0-9), 
    -- and sum of digits is 4.
    Finset.sum (Finset.range 10) fun a1 =>
    Finset.sum (Finset.range 10) fun a2 =>
    Finset.sum (Finset.range 10) fun a3 =>
    Finset.sum (Finset.range 10) fun a4 =>
    Finset.sum (Finset.range 10) fun a5 =>
    Finset.sum (Finset.range 10) fun a6 =>
    Finset.sum (Finset.range 10) fun a7 =>
    Finset.sum (Finset.range 10) fun a8 =>
      if a1 ≥ 1 ∧ a1 + a2 + a3 + a4 + a5 + a6 + a7 + a8 = 4 then 1 else 0
  eight_digit_count = 120 := by sorry
