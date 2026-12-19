import Mathlib
open Polynomial Complex

def poly (i : Fin 3) (p q r : ℝ) : Polynomial ℝ :=
  match i with
  | 0 => C p * X^2 + C q * X + C r
  | 1 => C q * X^2 + C (2 * r) * X + C p
  | 2 => C r * X^2 + C (2 * p) * X + C q

theorem inmo_2005_3 (p q r : ℝ) (hp : 0 < p) (hq : 0 < q) (hr : 0 < r) (hne : ¬(p = q ∧ q = r))
    (i j : Fin 3) (hij : i ≠ j) (α : ℂ)
    (h_i : (poly i p q r).IsRoot α) (h_j : (poly j p q r).IsRoot α) :
    α.im = 0 ∧ α.re < 0 ∧ (∀ k : Fin 3, k ≠ i ∧ k ≠ j → (poly k p q r).discr < 0) := by sorry
