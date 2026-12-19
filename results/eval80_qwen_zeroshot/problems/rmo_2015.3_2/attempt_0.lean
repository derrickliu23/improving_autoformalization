import Mathlib

theorem rmo_2015_3_2 : ∀ (a b : ℝ) (P : ℝ → ℝ) (hP : ∀ x, P x = x^2 + a*x + b),
    (∃ d : ℤ, (P (-1))^2 ∈ ℤ ∧ (P 0)^2 ∈ ℤ ∧ (P 1)^2 ∈ ℤ ∧
      ((P 0)^2 - (P (-1))^2 = d ∧ (P 1)^2 - (P 0)^2 = d)) →
    a ∈ ℤ ∧ b ∈ ℤ :=
by sorry
