import Mathlib

open Polynomial

noncomputable section

def p1 (p q r : ℝ) : ℝ[X] := C p * X ^ 2 + C q * X + C r
def p2 (p q r : ℝ) : ℝ[X] := C q * X ^ 2 + C (2 * r) * X + C p
def p3 (p q r : ℝ) : ℝ[X] := C r * X ^ 2 + C (2 * p) * X + C q

theorem inmo_2005_3 (p q r : ℝ) (hp : 0 < p) (hq : 0 < q) (hr : 0 < r) (hne : ¬(p = q ∧ q = r)) :
    (∃ α : ℝ,
      (aeval α (p1 p q r) = 0 ∧ aeval α (p2 p q r) = 0) ∨
      (aeval α (p2 p q r) = 0 ∧ aeval α (p3 p q r) = 0) ∨
      (aeval α (p3 p q r) = 0 ∧ aeval α (p1 p q r) = 0))
      →
    (∀ α : ℝ,
      (aeval α (p1 p q r) = 0 ∧ aeval α (p2 p q r) = 0 → α < 0 ∧ (∀ z : ℂ, aeval z (p3 p q r) = 0 → z.im ≠ 0)) ∧
      (aeval α (p2 p q r) = 0 ∧ aeval α (p3 p q r) = 0 → α < 0 ∧ (∀ z : ℂ, aeval z (p1 p q r) = 0 → z.im ≠ 0)) ∧
      (aeval α (p3 p q r) = 0 ∧ aeval α (p1 p q r) = 0 → α < 0 ∧ (∀ z : ℂ, aeval z (p2 p q r) = 0 → z.im ≠ 0)))
  := by sorry

end noncomputable
