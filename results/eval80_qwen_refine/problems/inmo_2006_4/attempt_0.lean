import Mathlib

open Finset

/-- We formalize the 9x9 chessboard as the set of positions `Fin 9 × Fin 9`.
A 2×2 block is determined by its top-left corner `(i, j)` such that `i < 8` and `j < 8`.
The four squares in the block are `(i,j)`, `(i,j+1)`, `(i+1,j)`, `(i+1,j+1)`.
We state that for any subset `R` of 46 red squares, there exists a 2×2 block where at least three of the four squares are in `R`. -/
theorem inmo_2006_4 :
    ∀ R : Finset (Fin 9 × Fin 9), #R = 46 →
      ∃ i : Fin 8, ∃ j : Fin 8,
        #{p ∈ ({(i, j), (i, j + 1), (i + 1, j), (i + 1, j + 1)} : Finset (Fin 9 × Fin 9)) | p ∈ R} ≥ 3 :=
by sorry
