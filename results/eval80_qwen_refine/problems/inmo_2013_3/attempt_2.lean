import Mathlib

open scoped Nat Polynomial

theorem inmo_2013_3 (a b c d : ℕ) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hd : 0 < d) (habcd : a ≥ b ∧ b ≥ c ∧ c ≥ d) :
    ∀ x : ℤ,
      ¬ (eval x (X ^ 4 - C ↑a * X ^ 3 - C ↑b * X ^ 2 - C ↑c * X - C ↑d : Polynomial ℤ) = 0) :=
  by sorry
