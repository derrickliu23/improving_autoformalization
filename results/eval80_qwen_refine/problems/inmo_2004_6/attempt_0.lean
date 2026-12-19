import Mathlib

open Finset

theorem inmo_2004_6 : Odd #{(a, b, c, d, e) ∈ (univ : Finset (ℕ × ℕ × ℕ × ℕ × ℕ)) | 0 < a ∧ 0 < b ∧ 0 < c ∧ 0 < d ∧ 0 < e ∧ a * b * c * d * e = 5 * (b * c * d * e + a * c * d * e + a * b * d * e + a * b * c * e + a * b * c * d)} := by
  sorry
