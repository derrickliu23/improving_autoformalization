import Mathlib

open scoped Nat Finset

theorem rmo_2015_5_8 (a b c d : ℕ)
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hd : 0 < d)
    (hdiv1 : a ∣ b + c + d) (hdiv2 : b ∣ a + c + d) (hdiv3 : c ∣ a + b + d) (hdiv4 : d ∣ a + b + c)
    (hconv1 : a < b + c + d) (hconv2 : b < a + c + d) (hconv3 : c < a + b + d) (hconv4 : d < a + b + c) :
    a = b ∨ a = c ∨ a = d ∨ b = c ∨ b = d ∨ c = d := by
  sorry
