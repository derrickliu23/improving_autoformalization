import Mathlib

def pellSeq : ℕ → ℤ
  | 0 => 0
  | 1 => 1
  | (n + 2) => 2 * pellSeq (n + 1) + pellSeq n

theorem inmo_2010_6 :
    (∀ m : ℕ, 0 < m → ∀ j : ℕ, j ≤ m →
      (2 * pellSeq m) ∣ (pellSeq (m + j) + (-1 : ℤ) ^ j * pellSeq (m - j))) ∧
    (∀ n k : ℕ, (2 : ℤ) ^ k ∣ (n : ℤ) → (2 : ℤ) ^ k ∣ pellSeq n) := by sorry
