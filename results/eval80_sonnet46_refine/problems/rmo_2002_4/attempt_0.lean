import Mathlib

theorem rmo_2002_4 (a b : Fin 5 → ℕ)
    (ha : StrictMono a)
    (hb : StrictAnti b)
    (hrange : Finset.image a Finset.univ ∪ Finset.image b Finset.univ = Finset.Icc 1 10)
    (hdisj : Disjoint (Finset.image a Finset.univ) (Finset.image b Finset.univ)) :
    (∀ j : Fin 5, 6 ≤ max (a j) (b j)) ∧
    (∑ j : Fin 5, Int.natAbs ((a j : ℤ) - (b j : ℤ)) = 25) := by
  sorry
