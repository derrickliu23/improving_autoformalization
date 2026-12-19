import Mathlib

def a : ℕ → ℤ
| 0 => 0
| 1 => 1
| n + 2 => 2 * a (n + 1) + a n

theorem inmo_2010_6 : 
  (∀ m : ℕ, 0 < m → ∀ j : ℕ, j ≤ m → (2 * a m) ∣ (a (m + j) + (-1) ^ j * a (m - j))) ∧
  (∀ n k : ℕ, 2^k ∣ n → (2^k : ℤ) ∣ a n) := by sorry
