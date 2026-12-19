import Mathlib

open Nat

def rmo_2002_4_partition (a b : Fin 5 → ℕ) : Prop :=
  (Set.BijOn a (Set.univ : Set (Fin 5)) (Finset.range 11 \ Set.singleton 0).val) ∧
  (Set.BijOn b (Set.univ : Set (Fin 5)) (Finset.range 11 \ Set.singleton 0).val) ∧
  (∀ i j : Fin 5, i < j → a i < a j) ∧
  (∀ i j : Fin 5, i < j → b i > b j) ∧
  Disjoint (Set.range a) (Set.range b) ∧
  Set.range a ∪ Set.range b = Finset.range 11 \ Set.singleton 0

theorem rmo_2002_4 :
  ∀ {a b : Fin 5 → ℕ}, rmo_2002_4_partition a b →
    (∀ j : Fin 5, max (a j) (b j) ≥ 6) ∧
    (∑ j : Fin 5, |a j - b j|) = 25 :=
by sorry
