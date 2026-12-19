import Mathlib

def lam (m : ℤ) : ℕ → ℤ
  | 0 => 2
  | 1 => -m
  | n+2 => -m * lam m (n+1) + lam m n

theorem rmo_2004_3 (m : ℤ) (hm : Odd m) : ∀ n : ℕ, Int.gcd (lam m n) (lam m (n+1)) = 1 := by
  sorry
