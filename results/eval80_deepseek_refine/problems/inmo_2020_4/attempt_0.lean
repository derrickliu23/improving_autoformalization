import Mathlib

open Finset

theorem inmo_2020_4 (n : ℕ) (a : ℕ → ℝ) (hn : n ≥ 3)
    (h_pos : ∀ i ∈ Finset.Icc 1 n, 1 < a i)
    (h_mono : ∀ i ∈ Finset.Ico 1 n, a i ≤ a (i + 1))
    (h_sum : ∑ i ∈ Finset.Icc 1 n, a i = 2 * (n : ℝ)) :
    ∑ k ∈ Finset.Icc 1 (n - 1), (∏ i ∈ Finset.Icc 1 k, a i) ≤ ∏ i ∈ Finset.Icc 1 n, a i := by
  sorry
