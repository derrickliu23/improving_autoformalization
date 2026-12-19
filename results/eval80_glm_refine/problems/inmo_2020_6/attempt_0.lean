import Mathlib

open Finset

/-- A 5×5 board. -/
def Board : Type := Fin 5 × Fin 5

instance : Fintype Board := inferInstance

/-- A stromino is a 3×1 rectangle. This type represents a placement on the 5×5 board.
- `h r c`: horizontal stromino at row r, covering columns c, c+1, c+2.
- `v r c`: vertical stromino at column c, covering rows r, r+1, r+2. -/
inductive StrominoPos : Type where
  | h : Fin 5 → Fin 3 → StrominoPos
  | v : Fin 3 → Fin 5 → StrominoPos

/-- Squares covered by a stromino placement. -/
def StrominoPos.covers (s : StrominoPos) : Finset Board :=
  match s with
  | .h r c => 
      {(r, ⟨c.val, Nat.lt_of_lt_of_le c.isLt (by decide)⟩), 
       (r, ⟨c.val + 1, by have := c.isLt; omega⟩), 
       (r, ⟨c.val + 2, by have := c.isLt; omega⟩)}
  | .v r c =>
      {(⟨r.val, Nat.lt_of_lt_of_le r.isLt (by decide)⟩, c), 
       (⟨r.val + 1, by have := r.isLt; omega⟩, c), 
       (⟨r.val + 2, by have := r.isLt; omega⟩, c)}

/-- Number of strominos covering a given square. -/
def coverage (placements : Fin 16 → StrominoPos) (sq : Board) : ℕ :=
  #(univ.filter (fun i : Fin 16 => sq ∈ (placements i).covers))

/-- A 5×5 board cannot be covered by 16 strominos such that each stromino covers exactly
three unit squares and every unit square is covered by either one or two strominos. -/
theorem inmo_2020_6 :
    ¬ ∃ (placements : Fin 16 → StrominoPos),
      ∀ sq : Board, coverage placements sq = 1 ∨ coverage placements sq = 2 := by
  sorry
