import Mathlib

open scoped Finset

theorem inmo_2001_4 :
  (∀ s : Finset ℤ, s.card = 9 → ∃ a b c d, a ∈ s ∧ b ∈ s ∧ c ∈ s ∧ d ∈ s ∧ 20 ∣ a + b - c - d) ∧
  (∃ s : Finset ℤ, s.card = 8 ∧ ∀ a b c d, a ∈ s → b ∈ s → c ∈ s → d ∈ s → ¬20 ∣ a + b - c - d) := by
  sorry
