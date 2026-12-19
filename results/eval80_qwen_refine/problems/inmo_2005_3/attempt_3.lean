import Mathlib

open Polynomial

noncomputable def p1 (p q r : ℝ) : ℝ[X] := C p * X ^ 2 + C q * X + C r
noncomputable def p2 (p q r : ℝ) : ℝ[X] := C q * X ^ 2 + C (2 * r) * X + C p
noncomputable def p3 (p q r : ℝ) : ℝ[X] := C r * X ^ 2 + C (2 * p) * X + C q

theorem inmo_2005_3 (p q r : ℝ) (hp : 0 < p) (hq : 0 < q) (hr : 0 < r) (hne : ¬(p = q ∧ q = r)) :
    (∀ α : ℝ, (p1 p q r).IsRoot α ∧ (p2 p q r).IsRoot α → α < 0 ∧ (p3 p q r).roots.toFinset.card = 0) ∧
    (∀ α : ℝ, (p2 p q r).IsRoot α ∧ (p3 p q r).IsRoot α → α < 0 ∧ (p1 p q r).roots.toFinset.card = 0) ∧
    (∀ α : ℝ, (p3 p q r).IsRoot α ∧ (p1 p q r).IsRoot α → α < 0 ∧ (p2 p q r).roots.toFinset.card = 0) := by sorry
