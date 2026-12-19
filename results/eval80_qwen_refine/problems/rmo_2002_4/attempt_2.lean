import Mathlib

open Finset

theorem rmo_2002_4 :
    ∀ (A B : Finset ℕ) (hA : #A = 5) (hB : #B = 5) (hdj : Disjoint A B) (hu : A ∪ B = Icc 1 10)
      (a : Fin 5 → ℕ) (ha : A = univ.image a ∧ StrictMono a)
      (b : Fin 5 → ℕ) (hb : B = univ.image b ∧ StrictMono (fun i => b (4 - i))),
      (∀ j : Fin 5, max (a j) (b j) ≥ 6) ∧
      ∑ j : Fin 5, Int.natAbs (↑(a j) - ↑(b j)) = 25 := by sorry
