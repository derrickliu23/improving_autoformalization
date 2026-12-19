import Mathlib

open Polynomial

theorem inmo_2005_3 (p q r : ℝ) (hp : 0 < p) (hq : 0 < q) (hr : 0 < r) (hne : ¬(p = q ∧ q = r))
    (α : ℝ) (h_common12 : eval α (C p * X ^ 2 + C q * X + C r : ℝ[X]) = 0 ∧
             eval α (C q * X ^ 2 + C 2 * C r * X + C p : ℝ[X]) = 0)
    ∨ (h_common23 : eval α (C q * X ^ 2 + C 2 * C r * X + C p : ℝ[X]) = 0 ∧
             eval α (C r * X ^ 2 + C 2 * C p * X + C q : ℝ[X]) = 0)
    ∨ (h_common31 : eval α (C r * X ^ 2 + C 2 * C p * X + C q : ℝ[X]) = 0 ∧
             eval α (C p * X ^ 2 + C q * X + C r : ℝ[X]) = 0) :
    (α < 0 ∧ (∃ z : ℂ, z.im ≠ 0 ∧ aeval z (C r * X ^ 2 + C 2 * C p * X + C q) = 0) ∧
     ∃ w : ℂ, w.im ≠ 0 ∧ aeval w (C p * X ^ 2 + C q * X + C r) = 0 ∧
     ∃ v : ℂ, v.im ≠ 0 ∧ aeval v (C q * X ^ 2 + C 2 * C r * X + C p) = 0 := by
  sorry
