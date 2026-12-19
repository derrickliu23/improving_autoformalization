import Mathlib

open Finset

/-- The set of squares forming a 2x2 block with top-left corner given by (i, j) where i, j ∈ Fin 8.
    This effectively covers all 64 possible 2x2 blocks on a 9x9 grid. -/
def block (p : Fin 8 × Fin 8) : Finset (Fin 9 × Fin 9) :=
  let i := p.1.castSucc
  let j := p.2.castSucc
  {(i, j), (i + 1, j), (i, j + 1), (i + 1, j + 1)}

/-- Some 46 squares are randomly chosen from a 9 x 9 chess board and are coloured red.
    Show that there exists a 2 x 2 block of 4 squares of which at least three are coloured red. -/
theorem inmo_2006_4 (S : Finset (Fin 9 × Fin 9)) (hS : #S = 46) :
    ∃ p : Fin 8 × Fin 8, 3 ≤ #(block p ∩ S) := by
  sorry
