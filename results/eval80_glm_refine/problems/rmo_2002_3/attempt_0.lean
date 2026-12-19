import Mathlib

open scoped Nat Finset

theorem rmo_2002_3 (a b c : ℕ) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c)
    (hab : a ∣ b ^ 2) (hbc : b ∣ c ^ 2) (hca : c ∣ a ^ 2) :
    a * b * c ∣ (a + b + c) ^ 7 := by
  sorry
