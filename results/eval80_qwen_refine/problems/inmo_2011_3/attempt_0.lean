import Mathlib

open Polynomial

theorem inmo_2011_3 :
    ∀ {n : ℕ} (P Q : ℤ[X]) (r : ℚ),
      P.natDegree = n →
      Q.natDegree = n →
      (∀ k ∈ Finset.range n, P.coeff k = Q.coeff k) →
      Nat.Prime (P.leadingCoeff - Q.leadingCoeff) →
      P.IsRoot r →
      Q.IsRoot r →
      P.leadingCoeff * Q.coeff 0 - P.coeff 0 * Q.leadingCoeff ≠ 0 →
      ∃ m : ℤ, ↑m = r :=
  by sorry
