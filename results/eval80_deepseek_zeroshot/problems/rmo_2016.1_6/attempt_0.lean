import Mathlib

open Function

theorem rmo_2016_1_6 : ∀ (a : ℕ → ℕ) (hpos : ∀ n, 0 < a n), (∃ (A d : ℕ) (hd : d > 0), ∀ n, a n = A + n * d) → 
  ∃ (i : ℕ → ℕ) (hi : StrictMono i), ∀ n, a (i (n+1)) * a (i 0) = a (i n) * a (i 1) := by
  sorry
