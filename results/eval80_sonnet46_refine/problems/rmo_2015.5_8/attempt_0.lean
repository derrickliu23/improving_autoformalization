import Mathlib

theorem rmo_2015_5_8 (a b c d : ℕ) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hd : 0 < d)
    (hqa : a < b + c + d) (hqb : b < a + c + d) (hqc : c < a + b + d) (hqd : d < a + b + c)
    (h1 : a ∣ b + c + d) (h2 : b ∣ a + c + d) (h3 : c ∣ a + b + d) (h4 : d ∣ a + b + c) :
    a = b ∨ a = c ∨ a = d ∨ b = c ∨ b = d ∨ c = d := by sorry
