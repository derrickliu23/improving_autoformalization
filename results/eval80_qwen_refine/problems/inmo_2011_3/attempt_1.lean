import Mathlib

open Polynomial

theorem inmo_2011_3 :
    ∀ {n : ℕ} (P Q : ℤ[X]) (r : ℚ),
      P.natDegree = n →
      Q.natDegree = n →
      P.coeff (n - 1) = Q.coeff (n - 1) →
      Nat.Prime (Int.natAbs (P.leadingCoeff - Q.leadingCoeff)) →
      aeval r P = 0 →
      aeval r Q = 0 →
      P.leadingCoeff * Q.coeff 0 - P.coeff 0 * Q.leadingCoeff ≠ 0 →
      ∃ m : ℤ, ↑m = r :=
  by sorry
