import Mathlib

open Polynomial

theorem inmo_2013_3 (a b c d : ℕ) (ha_pos : 0 < a) (hb_pos : 0 < b) (hc_pos : 0 < c) (hd_pos : 0 < d)
    (h_ineq1 : a ≥ b) (h_ineq2 : b ≥ c) (h_ineq3 : c ≥ d) : 
    ¬∃ (x : ℤ), (x ^ 4 - (a : ℤ) * x ^ 3 - (b : ℤ) * x ^ 2 - (c : ℤ) * x - (d : ℤ)) = 0 := by
  sorry
