import Mathlib

open Polynomial

theorem inmo_2011_3 (P Q : ℤ[X]) 
    (hdeg_pos : 0 < P.natDegree)
    (hdeg : P.natDegree = Q.natDegree)
    (hprime : Nat.Prime (P.leadingCoeff - Q.leadingCoeff).toNat)
    (hcoeff : P.coeff (P.natDegree - 1) = Q.coeff (P.natDegree - 1))
    (hnonzero : P.leadingCoeff * Q.coeff 0 - P.coeff 0 * Q.leadingCoeff ≠ 0)
    (r : ℚ) (hrP : aeval r P = 0) (hrQ : aeval r Q = 0) :
    r.den = 1 := by
  sorry
