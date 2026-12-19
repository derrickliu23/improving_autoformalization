import Mathlib
open Polynomial

theorem inmo_2011_3 (n : ℕ) (hn : 1 ≤ n) (P Q : Polynomial ℤ)
    (hPdeg : P.natDegree = n) (hQdeg : Q.natDegree = n)
    (hprime : Prime (P.coeff n - Q.coeff n))
    (hcoeff : P.coeff (n - 1) = Q.coeff (n - 1))
    (hne : P.coeff n * Q.coeff 0 - P.coeff 0 * Q.coeff n ≠ 0)
    (r : ℚ) (hrP : aeval r P = 0) (hrQ : aeval r Q = 0) :
    ∃ z : ℤ, r = z := by sorry
