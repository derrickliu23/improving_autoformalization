import Mathlib

def rmo_2004_3_lambda (m : ℤ) : ℕ → ℤ
  | 0 => 2
  | 1 => -m
  | (n + 2) => -m * rmo_2004_3_lambda m (n + 1) + rmo_2004_3_lambda m n

theorem rmo_2004_3 (m : ℤ) (hm : Odd m) (α β : ℂ)
    (hsum : α + β = -(m : ℂ)) (hprod : α * β = -1) :
    (∀ n : ℕ, α ^ n + β ^ n = ((rmo_2004_3_lambda m n : ℤ) : ℂ)) ∧
    (∀ n : ℕ, Int.gcd (rmo_2004_3_lambda m n) (rmo_2004_3_lambda m (n + 1)) = 1) := by
  sorry
