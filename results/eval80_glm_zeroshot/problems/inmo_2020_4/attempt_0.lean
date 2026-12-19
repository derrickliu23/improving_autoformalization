import Mathlib
open BigOperators

theorem inmo_2020_4 (n : ℕ) (a : Fin n → ℝ)
    (hn : 3 ≤ n)
    (ha1 : 1 < a 0)
    (hmono : Monotone a)
    (hsum : ∑ i : Fin n, a i = 2 * n) :
    (∑ k : Fin n in Finset.univ.filter (fun k => k.val < n - 1),
       ∏ i : Fin n in Finset.univ.filter (fun i => i ≤ k), a i) ≤
    (∏ i : Fin n, a i) :=
  by sorry
