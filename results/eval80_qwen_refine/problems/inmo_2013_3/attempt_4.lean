import Mathlib

open scoped Nat

theorem inmo_2013_3 (a b c d : ℕ) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hd : 0 < d) (habcd : a ≥ b ∧ b ≥ c ∧ c ≥ d) :
    ∀ x : ℤ,
      ¬ (Polynomial.eval x
          (Polynomial.X ^ 4 -
           Polynomial.C ↑a * Polynomial.X ^ 3 -
           Polynomial.C ↑b * Polynomial.X ^ 2 -
           Polynomial.C ↑c * Polynomial.X -
           Polynomial.C ↑d : Polynomial ℤ) =
         0) :=
  by sorry
