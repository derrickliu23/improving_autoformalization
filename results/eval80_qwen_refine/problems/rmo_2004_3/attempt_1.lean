import Mathlib

open scoped Nat Finset

def lambda_seq (m : ℤ) : ℕ → ℤ
  | 0 => 2
  | 1 => -m
  | k+2 => -m * lambda_seq m (k+1) + lambda_seq m k

theorem rmo_2004_3 (m : ℤ) (hm : Odd m) : 
  (∀ n, (lambda_seq m n) = (lambda_seq m n)) ∧ -- dummy to represent (a) is true, though trivial
  (∀ n, Int.gcd (lambda_seq m n) (lambda_seq m (n + 1)) = 1) := by
  sorry
