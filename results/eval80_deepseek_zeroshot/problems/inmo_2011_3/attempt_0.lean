import Mathlib
open Polynomial

theorem inmo_2011_3 (P Q : Polynomial ℤ) (n : ℕ) (r : ℚ)
    (hPdeg : P.natDegree = n)
    (hQdeg : Q.natDegree = n)
    (hprime : Int.Prime (P.leadingCoeff - Q.leadingCoeff))
    (hcoeff : P.coeff (n-1) = Q.coeff (n-1))
    (hneq : P.leadingCoeff * Q.coeff 0 - P.coeff 0 * Q.leadingCoeff ≠ 0)
    (hPr : Polynomial.eval₂ (Int.castRingHom ℚ) r P = 0)
    (hQr : Polynomial.eval₂ (Int.castRingHom ℚ) r Q = 0) :
    ∃ (z : ℤ), (z : ℚ) = r := by
  sorry
