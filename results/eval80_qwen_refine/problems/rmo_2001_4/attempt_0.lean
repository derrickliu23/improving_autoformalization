import Mathlib

open Finset

theorem rmo_2001_4 :
    ∀ (n : ℕ) (hn : Odd n) (a : Fin n → Fin n → ℕ),
      (∀ i, Set.memPerm (fun j => a i j) (univ : Finset (Fin n)) [1, 2, 3, Fin n]) ∧
      (∀ i j, a i j = a j i) →
      Set.memPerm (fun i => a i i) (univ : Finset (Fin n)) [1, 2, 3, Fin n] := by
  sorry
