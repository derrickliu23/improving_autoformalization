import Mathlib

open Polynomial

-- Define the three polynomials given in the problem for clarity
def inmo_2005_3_p1 (p q r : ℝ) : ℝ[X] := C p * X ^ 2 + C q * X + C r
def inmo_2005_3_p2 (p q r : ℝ) : ℝ[X] := C q * X ^ 2 + C (2 * r) * X + C p
def inmo_2005_3_p3 (p q r : ℝ) : ℝ[X] := C r * X ^ 2 + C (2 * p) * X + C q

theorem inmo_2005_3 (p q r : ℝ) (hp : 0 < p) (hq : 0 < q) (hr : 0 < r) (hne : ¬(p = q ∧ q = r)) :
    (∃ α : ℝ,
      (eval α (inmo_2005_3_p1 p q r) = 0 ∧ eval α (inmo_2005_3_p2 p q r) = 0) ∨
      (eval α (inmo_2005_3_p2 p q r) = 0 ∧ eval α (inmo_2005_3_p3 p q r) = 0) ∨
      (eval α (inmo_2005_3_p3 p q r) = 0 ∧ eval α (inmo_2005_3_p1 p q r) = 0)) →
    (∀ α : ℝ,
      ((eval α (inmo_2005_3_p1 p q r) = 0 ∧ eval α (inmo_2005_3_p2 p q r) = 0) → α < 0 ∧ ∃ z : ℂ, z.im ≠ 0 ∧ aeval z (inmo_2005_3_p3 p q r) = 0) ∧
      ((eval α (inmo_2005_3_p2 p q r) = 0 ∧ eval α (inmo_2005_3_p3 p q r) = 0) → α < 0 ∧ ∃ z : ℂ, z.im ≠ 0 ∧ aeval z (inmo_2005_3_p1 p q r) = 0) ∧
      ((eval α (inmo_2005_3_p3 p q r) = 0 ∧ eval α (inmo_2005_3_p1 p q r) = 0) → α < 0 ∧ ∃ z : ℂ, z.im ≠ 0 ∧ aeval z (inmo_2005_3_p2 p q r) = 0)) := by
  sorry
