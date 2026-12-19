import Mathlib

open Finset

theorem inmo_2020_4 (n : ℕ) (hn : 3 ≤ n) (a : ℕ → ℝ)
    (ha1 : 1 < a 1)
    (ha_mono : ∀ i, 1 ≤ i → i < n → a i ≤ a (i + 1))
    (ha_sum : ∑ i ∈ Icc 1 n, a i = 2 * (n : ℝ)) :
    ∑ k ∈ Icc 1 (n - 1), ∏ i ∈ Icc 1 k, a i ≤ ∏ i ∈ Icc 1 n, a i := by
  sorry
