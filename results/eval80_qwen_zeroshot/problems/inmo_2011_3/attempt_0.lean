import Mathlib
import Mathlib.Algebra.Polynomial.Basic
import Mathlib.Data.Rat.Defs

open Polynomial

theorem inmo_2011_3 : ∀ {n : ℕ} (P Q : Polynomial ℤ) (r : ℚ),
    (∃ a : Fin n.succ → ℤ, P = ∑ i : Fin n.succ, Polynomial.C (a i) * X ^ i ∧
                 (∃ b : Fin n.succ → ℤ, Q = ∑ i : Fin n.succ, Polynomial.C (b i) * X ^ i)) →
    (∃ (a_n b_n : ℤ) (a_n_minus_b_n_prime : Fact (Nat.Prime (Int.natAbs (a_n - b_n)))),
        P.leadingCoeff = a_n ∧ Q.leadingCoeff = b_n) →
    (P.coeff (n - 1) = Q.coeff (n - 1)) →
    (a_n * Q.constantTerm - P.constantTerm * b_n ≠ 0) →
    (Polynomial.aeval r P = 0 ∧ Polynomial.aeval r Q = 0) →
    r.IsInt := by sorry
