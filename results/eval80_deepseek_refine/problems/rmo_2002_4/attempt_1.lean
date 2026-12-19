import Mathlib

open Finset

theorem rmo_2002_4 (a_seq b_seq : Fin 5 → ℕ)
    (h_a_inc : StrictMono a_seq)
    (h_b_dec : StrictAnti b_seq)
    (h_range : Finset.image a_seq Finset.univ ∪ Finset.image b_seq Finset.univ = Finset.Icc 1 10)
    (h_disj : Finset.image a_seq Finset.univ ∩ Finset.image b_seq Finset.univ = ∅) :
    (∀ j : Fin 5, max (a_seq j) (b_seq j) ≥ 6) ∧ (∑ j : Fin 5, Int.natAbs ((a_seq j : ℤ) - (b_seq j : ℤ)) = 25) := by
  sorry
