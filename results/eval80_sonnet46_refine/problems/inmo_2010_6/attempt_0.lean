import Mathlib

def inmo_2010_6_seq : ℕ → ℤ
  | 0 => 0
  | 1 => 1
  | (n + 2) => 2 * inmo_2010_6_seq (n + 1) + inmo_2010_6_seq n

theorem inmo_2010_6 :
    (∀ m : ℕ, 0 < m → ∀ j : ℕ, j ≤ m →
      (2 * inmo_2010_6_seq m) ∣
        (inmo_2010_6_seq (m + j) + (-1 : ℤ) ^ j * inmo_2010_6_seq (m - j))) ∧
    (∀ n k : ℕ, (2 : ℕ) ^ k ∣ n → (2 : ℤ) ^ k ∣ inmo_2010_6_seq n) := by
  sorry
