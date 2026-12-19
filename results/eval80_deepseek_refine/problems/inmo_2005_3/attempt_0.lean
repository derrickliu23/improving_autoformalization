import Mathlib

open Polynomial
open Complex

theorem inmo_2005_3 (p q r : ℝ) (hp : 0 < p) (hq : 0 < q) (hr : 0 < r) (hneq : ¬ (p = q ∧ q = r)) :
    ∀ α : ℂ, ( (aeval α (C p * X ^ 2 + C q * X + C r) = 0 ∧ aeval α (C q * X ^ 2 + C (2 * r) * X + C p) = 0) ∨
               (aeval α (C q * X ^ 2 + C (2 * r) * X + C p) = 0 ∧ aeval α (C r * X ^ 2 + C (2 * p) * X + C q) = 0) ∨
               (aeval α (C p * X ^ 2 + C q * X + C r) = 0 ∧ aeval α (C r * X ^ 2 + C (2 * p) * X + C q) = 0) ) →
    (∃ β : ℝ, β < 0 ∧ (β : ℂ) = α) ∧
    ( (aeval α (C p * X ^ 2 + C q * X + C r) = 0 ∧ aeval α (C q * X ^ 2 + C (2 * r) * X + C p) = 0 → (2 * p) ^ 2 - 4 * r * q < 0) ∧
      (aeval α (C q * X ^ 2 + C (2 * r) * X + C p) = 0 ∧ aeval α (C r * X ^ 2 + C (2 * p) * X + C q) = 0 → q ^ 2 - 4 * p * r < 0) ∧
      (aeval α (C p * X ^ 2 + C q * X + C r) = 0 ∧ aeval α (C r * X ^ 2 + C (2 * p) * X + C q) = 0 → (2 * r) ^ 2 - 4 * q * p < 0) ) := by
  sorry
