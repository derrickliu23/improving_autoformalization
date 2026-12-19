import Mathlib

open Polynomial

theorem inmo_2011_3 (P Q : ℤ[X]) (hP : P ≠ 0) (hQ : Q ≠ 0) (hdeg : P.natDegree = Q.natDegree)
    (hprime : Prime (P.leadingCoeff - Q.leadingCoeff)) (hdiff_pos : 0 < P.leadingCoeff - Q.leadingCoeff)
    (hcoeff : P.coeff (P.natDegree - 1) = Q.coeff (P.natDegree - 1))
    (hprod : P.leadingCoeff * Q.coeff 0 - P.coeff 0 * Q.leadingCoeff ≠ 0) :
    ∀ r : ℚ, aeval r P = 0 ∧ aeval r Q = 0 → ∃ k : ℤ, (k : ℚ) = r := by
  sorry
