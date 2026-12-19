import Mathlib

open Finset

theorem rmo_2002_4
    (a b : Fin 5 → ℕ)
    (ha : StrictMono a)
    (hb : StrictAnti b)
    (hcover : Set.range a ∪ Set.range b = Set.Icc 1 10)
    (hdisj : Disjoint (Set.range a) (Set.range b)) :
    (∀ j : Fin 5, 6 ≤ max (a j) (b j)) ∧
    ∑ j : Fin 5, |(a j : ℤ) - b j| = 25 := by
  sorry
