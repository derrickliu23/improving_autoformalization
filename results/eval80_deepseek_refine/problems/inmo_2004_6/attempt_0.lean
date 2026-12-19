import Mathlib

open Set

theorem inmo_2004_6 : Odd (Set.ncard { x : ℕ × ℕ × ℕ × ℕ × ℕ |
    let (a, b, c, d, e) := x in
    0 < a ∧ 0 < b ∧ 0 < c ∧ 0 < d ∧ 0 < e ∧
    a * b * c * d * e = 5 * (b * c * d * e + a * c * d * e + a * b * d * e + a * b * c * e + a * b * c * d) }) := by
  sorry
