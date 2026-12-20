import Mathlib

def rmo2004_3_lambda (m : ℤ) : ℕ → ℤ
  | 0 => 2
  | 1 => -m
  | (n + 2) => -m * rmo2004_3_lambda m (n + 1) + rmo2004_3_lambda m n

theorem rmo_2004_3 (m : ℤ) (hm : Odd m)
    (α β : ℂ)
    (hsum : α + β = -(m : ℂ))
    (hprod : α * β = -1) :
    (∀ n : ℕ, α ^ n + β ^ n = (rmo2004_3_lambda m n : ℂ)) ∧
    (∀ n : ℕ, Int.gcd (rmo2004_3_lambda m n) (rmo2004_3_lambda m (n + 1)) = 1) := by
  sorry
