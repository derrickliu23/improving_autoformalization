import Mathlib

def a : ℕ → ℕ
  | 0 => 0
  | 1 => 1
  | n + 2 => 2 * a (n + 1) + a n

theorem inmo_2010_6 :
    (∀ m j : ℕ, 0 < m → j ≤ m →
      (2 * (a m : ℤ)) ∣ ((a (m + j) : ℤ) + (-1 : ℤ)^j * (a (m - j) : ℤ))) ∧
    (∀ n k : ℕ, (2 ^ k) ∣ n → (2 ^ k) ∣ a n) :=
  by sorry
