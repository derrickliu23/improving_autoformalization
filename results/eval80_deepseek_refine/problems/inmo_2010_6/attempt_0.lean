import Mathlib

open Nat

-- Define the sequence by the recurrence: a₀ = 0, a₁ = 1, aₙ = 2aₙ₋₁ + aₙ₋₂ for n ≥ 2.
def a : ℕ → ℤ
  | 0 => 0
  | 1 => 1
  | n + 2 => 2 * a (n + 1) + a n

theorem inmo_2010_6 :
    (∀ (m : ℕ) (hm : 0 < m) (j : ℕ) (hj : j ≤ m), 2 * a m ∣ a (m + j) + (-1)^j * a (m - j)) ∧
    (∀ (n k : ℕ), (2 : ℤ)^k ∣ (n : ℤ) → (2 : ℤ)^k ∣ a n) := by
  sorry
