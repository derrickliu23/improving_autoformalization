import Mathlib

open scoped Finset

theorem inmo_2001_4 :
    (∀ f : Fin 9 → ℤ,
      ∃ s t : Finset (Fin 9),
        Disjoint s t ∧ s.card = 2 ∧ t.card = 2 ∧
        (∑ i ∈ s, (f i : ZMod 20)) = ∑ i ∈ t, (f i : ZMod 20)) ∧
    (∃ f : Fin 8 → ℤ,
      ∀ s t : Finset (Fin 8),
        Disjoint s t → s.card = 2 → t.card = 2 →
        (∑ i ∈ s, (f i : ZMod 20)) ≠ ∑ i ∈ t, (f i : ZMod 20)) :=
  by sorry
