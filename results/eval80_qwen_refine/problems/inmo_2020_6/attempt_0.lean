import Mathlib

open Finset

/-- A stromino is a 3 × 1 rectangle. We model the 5×5 board as `Fin 5 × Fin 5`.
   A placement of a stromino is either horizontal (covers `(i,j)`, `(i,j+1)`, `(i,j+2)`) or
   vertical (covers `(i,j)`, `(i+1,j)`, `(i+2,j)`), for valid indices.
   The problem is to show that there is no multiset (modeled as a finset with multiplicity via a function)
   of 16 strominos such that every square is covered exactly once or twice.

   Since we are only formalizing the statement, we define what a stromino placement is,
   what it means to cover a square, and state that no such covering exists.

   We define a `StrominoPlacement` as a finite collection (multiset) of stromino positions,
   but since we cannot easily use multisets, we instead quantify over a function from an index set of size 16.
   Each stromino is represented as a `Finset (Fin 5 × Fin 5)` of three consecutive squares.

   The covering condition is: for every `(i,j) : Fin 5 × Fin 5`, the number of strominos in the collection
   that contain `(i,j)` is either 1 or 2.
   But we want to show that **no such covering exists with exactly 16 strominos**.

   So the theorem states that for any 16 strominos (modeled as a function from `Fin 16`),
   at least one square is covered either 0, or ≥3 times.
-/

def isHorizontalStromino (i j : Fin 5) : Finset (Fin 5 × Fin 5) :=
  if h : j + 1 < 5 ∧ j + 2 < 5 then
    {(i, j), (i, j+1), (i, j+2)}
  else
    ∅

def isVerticalStromino (i j : Fin 5) : Finset (Fin 5 × Fin 5) :=
  if h : i + 1 < 5 ∧ i + 2 < 5 then
    {(i, j), (i+1, j), (i+2, j)}
  else
    ∅

def isValidStromino (s : Finset (Fin 5 × Fin 5)) : Prop :=
  ∃ i j, s = isHorizontalStromino i j ∨ s = isVerticalStromino i j

theorem inmo_2020_6 : ¬ ∃ (placement : Fin 16 → Finset (Fin 5 × Fin 5)),
    (∀ k, isValidStromino (placement k)) ∧
    (∀ sq : Fin 5 × Fin 5, 1 ≤ #{k ∈ univ | sq ∈ placement k} ∧ #{k ∈ univ | sq ∈ placement k} ≤ 2) := by
  sorry
