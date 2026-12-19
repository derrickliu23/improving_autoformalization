import Mathlib
open Finset

def HasGoodPairs (n : ℕ) : Prop :=
  ∀ f : Fin n → ℤ,
    ∃ s t : Finset (Fin n),
      s.card = 2 ∧ t.card = 2 ∧ Disjoint s t ∧
      (20 : ℤ) ∣ (∑ i in s, f i - ∑ j in t, f j)

theorem inmo_2001_4 : HasGoodPairs 9 ∧ ¬ HasGoodPairs 8 := by sorry
