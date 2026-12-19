import Mathlib

open Finset
open BigOperators

theorem inmo_2020_4 (n : ℕ) (hn : n ≥ 3) (a : Fin n → ℝ) (h_monotone : Monotone a) (h_gt_one : 1 < a 0)
    (h_sum : ∑ i : Fin n, a i = (2 * n : ℝ)) :
    ∑ k in Finset.Ico 1 n, ∏ i in (univ : Finset (Fin n)).filter (fun i => i.val < k), a i ≤ ∏ i : Fin n, a i := by
  sorry
