import Mathlib.Data.Int.Gcd
import Mathlib.Data.Int.Parity

def lam_seq (m : ℤ) : ℕ → ℤ
  | 0 => 2
  | 1 => -m
  | n+2 => -m * lam_seq m (n+1) + lam_seq m n

theorem rmo_2004_3 (m : ℤ) (hm : Odd m) : ∀ n : ℕ, Int.gcd (lam_seq m n) (lam_seq m (n+1)) = 1 := by sorry
