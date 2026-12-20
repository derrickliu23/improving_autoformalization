import Mathlib

theorem rmo_2016_1_6 (a : ℕ → ℕ)
    (hap : ∃ a0 d : ℕ, 0 < a0 ∧ 0 < d ∧ ∀ n : ℕ, a n = a0 + n * d) :
    ∃ f : ℕ → ℕ, StrictMono f ∧
    ∃ r : ℚ, 1 < r ∧ ∀ n : ℕ, (a (f n) : ℚ) = (a (f 0) : ℚ) * r ^ n := by sorry
