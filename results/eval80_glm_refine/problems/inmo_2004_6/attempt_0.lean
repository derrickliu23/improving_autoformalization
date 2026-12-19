import Mathlib

open Finset

theorem inmo_2004_6 :
    Odd (Set.ncard { t : ℕ × ℕ × ℕ × ℕ × ℕ |
      let (a, b, c, d, e) := t
      1 ≤ a ∧ 1 ≤ b ∧ 1 ≤ c ∧ 1 ≤ d ∧ 1 ≤ e ∧
      a * b * c * d * e = 5 * (b * c * d * e + a * c * d * e + a * b * d * e + a * b * c * e + a * b * c * d) }) := by
  sorry
