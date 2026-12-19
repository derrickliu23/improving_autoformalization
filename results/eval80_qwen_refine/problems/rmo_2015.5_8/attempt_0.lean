import Mathlib

open scoped Nat Finset

theorem rmo_2015_5_8 (a b c d : ℕ) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hd : 0 < d)
    (h1 : d ∣ a + b + c)
    (h2 : c ∣ a + b + d)
    (h3 : b ∣ a + c + d)
    (h4 : a ∣ b + c + d) :
    a = b ∨ a = c ∨ a = d ∨ b = c ∨ b = d ∨ c = d := by
  sorry
