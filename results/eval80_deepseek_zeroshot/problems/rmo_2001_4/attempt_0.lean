import Mathlib

open Matrix
open Finset

theorem rmo_2001_4 (n : ℕ) (A : Matrix (Fin n) (Fin n) ℕ) (hn : Nat.Odd n)
    (h_symm : ∀ i j, A i j = A j i) (h_row : ∀ i, image (A i) univ = Icc 1 n) :
    image (fun i : Fin n => A i i) univ = Icc 1 n := by
  sorry
