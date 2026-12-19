import Mathlib
open BigOperators

theorem rmo_2002_4
    (a b : Fin 5 → ℕ)
    (ha_vals : ∀ i, a i ∈ Set.Icc 1 10)
    (hb_vals : ∀ i, b i ∈ Set.Icc 1 10)
    (ha_inc : ∀ i j, i < j → a i < a j)
    (hb_dec : ∀ i j, i < j → b i > b j)
    (hdisj : Set.range a ∩ Set.range b = ∅)
    (hcover : Set.range a ∪ Set.range b = Set.Icc 1 10) :
    (∀ j, max (a j) (b j) ≥ 6) ∧
    (∑ j in Finset.univ, (max (a j) (b j) - min (a j) (b j))) = 25 :=
by sorry
