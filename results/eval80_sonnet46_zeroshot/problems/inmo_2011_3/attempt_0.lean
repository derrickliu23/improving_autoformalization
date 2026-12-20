import Mathlib

open Polynomial

theorem inmo_2011_3 (n : ℕ) (hn : 1 ≤ n)
    (P Q : Polynomial ℤ)
    (hPdeg : P.natDegree = n)
    (hQdeg : Q.natDegree = n)
    (hprime : Prime (P.coeff n - Q.coeff n))
    (hcoeff : P.coeff (n - 1) = Q.coeff (n - 1))
    (hnonzero : P.coeff n * Q.coeff 0 - P.coeff 0 * Q.coeff n ≠ 0)
    (r : ℚ)
    (hP : aeval r P = 0)
    (hQ : aeval r Q = 0) :
    ∃ z : ℤ, (z : ℚ) = r := by sorry
