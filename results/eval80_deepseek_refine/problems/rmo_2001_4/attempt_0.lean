import Mathlib
open Finset

theorem rmo_2001_4 (n : ℕ) (A : Matrix (Fin n) (Fin n) ℕ)
    (h_row : ∀ i, (univ : Finset (Fin n)).image (A i) = Icc 1 n)
    (h_symm : ∀ i j, A i j = A j i) (hn : Odd n) :
    (univ : Finset (Fin n)).image (fun i => A i i) = Icc 1 n := by
  sorry
