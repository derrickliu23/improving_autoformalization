import Mathlib

open Set

theorem inmo_2004_6 : Odd (Set.ncard { x : ℕ × ℕ × ℕ × ℕ × ℕ |
    match x with
    | (a, b, c, d, e) => 0 < a ∧ 0 < b ∧ 0 < c ∧ 0 < d ∧ 0 < e ∧
        a * b * c * d * e = 5 * (b * c * d * e + a * c * d * e + a * b * d * e + a * b * c * e + a * b * c * d) }) := by
  sorry
