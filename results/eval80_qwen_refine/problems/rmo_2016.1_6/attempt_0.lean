import Mathlib

/-- A strictly increasing sequence in arithmetic progression has an infinite geometric subsequence. -/
theorem rmo_2016_1_6 :
    ∀ (a : ℕ → ℕ), (∀ n, a n < a (n + 1)) → (∃ d, ∀ n, a (n + 1) - a n = d) →
      ∃ (f : ℕ → ℕ), StrictMono f ∧ ∃ (b r : ℕ), 1 ≤ b ∧ 1 < r ∧ ∀ n, a (f n) = b * r ^ n := by
  sorry
