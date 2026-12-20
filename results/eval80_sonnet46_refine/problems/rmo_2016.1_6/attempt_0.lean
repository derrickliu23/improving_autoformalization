import Mathlib

theorem rmo_2016_1_6 (a : ℕ → ℕ)
    (ha_pos : ∀ n, 0 < a n)
    (ha_ap : ∃ d : ℕ, 0 < d ∧ ∀ n, a (n + 1) = a n + d) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧
      ∃ r : ℚ, 1 < r ∧ ∀ k : ℕ, (a (φ (k + 1)) : ℚ) = r * (a (φ k) : ℚ) := by
  sorry
