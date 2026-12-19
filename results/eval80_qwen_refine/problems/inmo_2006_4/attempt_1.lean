import Mathlib

open Finset

/-- We formalize the 9x9 chessboard as the set of positions `Fin 9 × Fin 9`.
A 2×2 block is determined by its top-left corner `(i, j)` such that `i, j : Fin 8`, which we cast to `Fin 9`.
The four squares in the block are `(i',j')`, `(i',j'+1)`, `(i'+1,j')`, `(i'+1,j'+1)` where `i' = i.cast`, `j' = j.cast`.
We state that for any subset `R` of 46 red squares, there exists such a 2×2 block where at least three of the four squares are in `R`. -/
theorem inmo_2006_4 :
    ∀ R : Finset (Fin 9 × Fin 9), #R = 46 →
      ∃ i : Fin 8, ∃ j : Fin 8,
        let i' := i.cast; j' := j.cast;
        let block : List (Fin 9 × Fin 9) := [(i', j'), (i', j' + 1), (i' + 1, j'), (i' + 1, j' + 1)];
        #(block.toFinset.filter (· ∈ R)) ≥ 3 :=
by sorry
