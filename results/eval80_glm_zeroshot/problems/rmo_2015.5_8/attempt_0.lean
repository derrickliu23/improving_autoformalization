import Mathlib

theorem rmo_2015_5_8 (a b c d : ℕ)
    (hpos : 0 < a ∧ 0 < b ∧ 0 < c ∧ 0 < d)
    (hdiv : a ∣ b + c + d ∧ b ∣ a + c + d ∧ c ∣ a + b + d ∧ d ∣ a + b + c)
    (hconv : a + b + c > d ∧ a + b + d > c ∧ a + c + d > b ∧ b + c + d > a) :
    ¬ List.Nodup [a, b, c, d] := by sorry
