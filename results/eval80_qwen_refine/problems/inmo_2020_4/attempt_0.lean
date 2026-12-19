import Mathlib

open Finset

theorem inmo_2020_4 (n : ℕ) (hn : 3 ≤ n) (a : ℕ → ℝ) (ha₁ : 1 < a 1)
    (hamono : ∀ k, 1 ≤ k → k < n → a k ≤ a (k + 1)) (hsum : ∑ k ∈ Finset.Icc 1 n, a k = 2 * n) :
    ∑ k ∈ Finset.Icc 1 (n - 1), ∏ j ∈ Finset.Icc 1 k, a j ≤ ∏ j ∈ Finset.Icc 1 n, a j := by
  sorry
