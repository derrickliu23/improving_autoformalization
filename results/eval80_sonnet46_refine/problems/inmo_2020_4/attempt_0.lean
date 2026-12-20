import Mathlib

open Finset

theorem inmo_2020_4 (n : ℕ) (hn : 3 ≤ n) (a : ℕ → ℝ)
    (h_gt : 1 < a 1)
    (h_mono : ∀ i, 1 ≤ i → i < n → a i ≤ a (i + 1))
    (h_sum : ∑ i ∈ Finset.Icc 1 n, a i = 2 * (n : ℝ)) :
    ∑ k ∈ Finset.Icc 1 (n - 1), ∏ i ∈ Finset.Icc 1 k, a i ≤
    ∏ i ∈ Finset.Icc 1 n, a i := by
  sorry
