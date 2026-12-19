import Mathlib

open Finset

/-- We model the 9x9 chessboard as `Fin 9 × Fin 9`.
A 2×2 block is defined by its top-left corner `(i, j)` where `i`, `j` are in `Fin 9` with `i.1 < 8` and `j.1 < 8`.
The four squares are `(i,j)`, `(i,j+1)`, `(i+1,j)`, `(i+1,j+1)`.
We state that for any set `R` of 46 red squares, there is such a block where at least three squares are red. -/
theorem inmo_2006_4 :
    ∀ R : Finset (Fin 9 × Fin 9), #R = 46 →
      ∃ i : Fin 9, ∃ j : Fin 9, i.val < 8 ∧ j.val < 8 ∧
        let block : Finset (Fin 9 × Fin 9) := {(i, j), (i, j + 1), (i + 1, j), (i + 1, j + 1)};
        #(block ∩ R) ≥ 3 :=
by sorry
