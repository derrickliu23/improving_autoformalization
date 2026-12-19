import Mathlib

open Finset

/-- Let $(a_1, a_2, a_3, \ldots)$ be a strictly increasing sequence of positive integers in an
arithmetic progression. Prove that there is an infinite subsequence of the given sequence
whose terms are in a geometric progression. -/
theorem rmo_2016_1_6 (a : ℕ → ℕ) (hmono : StrictMono a) (hap : ∃ d : ℕ, ∀ n, a (n + 1) = a n + d)
    (hpos : ∀ n, 0 < a n) :
    ∃ (φ : ℕ → ℕ) (r : ℕ), StrictMono φ ∧ 2 ≤ r ∧ ∀ n, a (φ (n + 1)) = r * a (φ n) := by
  sorry
