import Mathlib

def t : ℕ → ℕ
  | 0 => 1
  | 1 => 2
  | n + 2 => 2 * t (n + 1) + t n

theorem inmo_2018_2 : ∀ n : ℕ, t n ∣ t (2 * n + 1) := by
  sorry
