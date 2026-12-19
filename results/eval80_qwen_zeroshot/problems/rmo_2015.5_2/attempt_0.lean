import Mathlib

open Nat

-- A 3-digit number ranges from 100 to 999.
-- We define a predicate for being a 3-digit number with at least one digit 5 and at most one digit 3.

def has_at_least_one_5 (n : ℕ) : Bool := 
  (n % 10 = 5) || ((n / 10) % 10 = 5) || (n / 100 = 5)

def has_at_most_one_3 (n : ℕ) : Bool :=
  ((n % 10 = 3) ? 1 : 0) + (((n / 10) % 10 = 3) ? 1 : 0) + ((n / 100 = 3) ? 1 : 0) ≤ 1

def is_3_digit (n : ℕ) : Bool := n ≥ 100 ∧ n ≤ 999

theorem rmo_2015_5_2 : (∑ n in Finset.range 1000, if (is_3_digit n ∧ has_at_least_one_5 n ∧ has_at_most_one_3 n) then 1 else 0) = 249 := by sorry
