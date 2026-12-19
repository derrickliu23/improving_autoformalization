import Mathlib

open Finset

/-- A 5×5 board. -/
def Board := Fin 5 × Fin 5
  deriving Fintype, DecidableEq

/-- A stromino is a 3×1 rectangle. 
  `h r c`: horizontal at row `r`, columns `c, c+1, c+2`.
  `v r c`: vertical at column `c`, rows `r, r+1, r+2`. -/
inductive StrominoPos : Type where
  | h : Fin 5 → Fin 3 → StrominoPos
  | v : Fin 3 → Fin 5 → StrominoPos

/-- Squares covered by a stromino placement. -/
def StrominoPos.covers (s : StrominoPos) : Finset Board :=
  match s with
  | .h r c =>
      let r' : Fin 5 := r
      let c0 : Fin 5 := ⟨c.val, by have h := c.isLt; exact Nat.lt_trans h (by decide)⟩
      let c1 : Fin 5 := ⟨c.val + 1, by have h := c.isLt; omega⟩
      let c2 : Fin 5 := ⟨c.val + 2, by have h := c.isLt; omega⟩
      {(r', c0), (r', c1), (r', c2)}
  | .v r c =>
      let c' : Fin 5 := c
      let r0 : Fin 5 := ⟨r.val, by have h := r.isLt; exact Nat.lt_trans h (by decide)⟩
      let r1 : Fin 5 := ⟨r.val + 1, by have h := r.isLt; omega⟩
      let r2 : Fin 5 := ⟨r.val + 2, by have h := r.isLt; omega⟩
      {(r0, c'), (r1, c'), (r2, c')}

/-- Number of strominos covering a given square. -/
def coverage (placements : Fin 16 → StrominoPos) (sq : Board) : ℕ :=
  #(univ.filter (fun i : Fin 16 => sq ∈ (placements i).covers))

/-- A 5×5 board cannot be covered by 16 strominos such that each stromino covers exactly
three unit squares and every unit square is covered by either one or two strominos. -/
theorem inmo_2020_6 :
    ¬ ∃ (placements : Fin 16 → StrominoPos),
      ∀ sq : Board, coverage placements sq = 1 ∨ coverage placements sq = 2 := by
  sorry
