import Mathlib

/-- A position on the 9x9 chess board -/
def Pos := Fin 9 × Fin 9

/-- A red coloring is a set of 46 positions -/
def Coloring (R : Set Pos) : Prop := R.card = 46

/-- A 2x2 block is defined by its top-left corner, which must be in Fin 8 × Fin 8 -/
def TwoByTwoBlock (tl : Fin 8 × Fin 8) : Set Pos :=
  { (tl.1, tl.2),
    (tl.1, tl.2 + 1),
    (tl.1 + 1, tl.2),
    (tl.1 + 1, tl.2 + 1) }

/-- The number of red squares in a given 2x2 block -/
def redCountInBlock (R : Set Pos) (tl : Fin 8 × Fin 8) : ℕ :=
  (R ∩ TwoByTwoBlock tl).card

/-- The statement of IMO 2006 Shortlist Problem 4: 
  In any coloring of 46 squares of a 9×9 board red, 
  there exists some 2×2 block containing at least three red squares. -/
theorem inmo_2006_4 : ∀ (R : Set Pos), Coloring R → ∃ (tl : Fin 8 × Fin 8), redCountInBlock R tl ≥ 3 :=
by sorry
