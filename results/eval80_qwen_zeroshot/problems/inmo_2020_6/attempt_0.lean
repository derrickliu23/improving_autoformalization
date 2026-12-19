import Mathlib

/-- A stromino is a 3x1 rectangle that can be placed horizontally or vertically. -/
def Stromino := { pos : ℤ × ℤ } × { dir : Bool } -- dir = true for horizontal, false for vertical

/-- Position (i, j) is covered by the stromino based on its position and direction. -/
def Stromino.covers (s : Stromino) (i j : ℤ) : Prop :=
  let (x, y) := s.fst.pos
  let horizontal := s.snd
  if horizontal then
    i = x ∧ (j = y ∨ j = y + 1 ∨ j = y + 2)
  else
    j = y ∧ (i = x ∨ i = x + 1 ∨ i = x + 2)

/-- A stromino is within bounds of the 5x5 board if all cells it covers are between 0 and 4 (inclusive). -/
def Stromino.valid (s : Stromino) : Prop :=
  ∀ i j, s.covers i j → 0 ≤ i ∧ i < 5 ∧ 0 ≤ j ∧ j < 5

/-- The entire 5x5 grid is the set of cells (i, j) with 0 ≤ i, j < 5. -/
def Grid := Set (ℕ × ℕ)
def grid5x5 : Grid := { p | p.1 < 5 ∧ p.2 < 5 }

/-- A covering is a multiset of 16 valid strominos such that each cell is covered either once or twice. -/
def Covering (S : Multiset Stromino) : Prop :=
  S.card = 16 ∧
  (∀ s ∈ S, Stromino.valid s) ∧
  (∀ i j, 0 ≤ i → i < 5 → 0 ≤ j → j < 5 →
    (∑ s in S, if s.covers i j then 1 else 0) ∈ {1, 2})

/-- Theorem: No such covering exists. -/
theorem inmo_2020_6 : ¬∃ S : Multiset Stromino, Covering S := by sorry
