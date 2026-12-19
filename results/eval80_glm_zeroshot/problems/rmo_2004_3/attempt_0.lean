import Mathlib

def lambdaSeq (m : ℤ) : ℕ → ℤ
  | 0 => 2
  | 1 => -m
  | k + 2 => lambdaSeq m k - m * lambdaSeq m (k + 1)

theorem rmo_2004_3 (m : ℤ) (hm : Odd m) (n : ℕ) :
    Int.gcd (lambdaSeq m n) (lambdaSeq m (n + 1)) = 1 := by
  sorry
