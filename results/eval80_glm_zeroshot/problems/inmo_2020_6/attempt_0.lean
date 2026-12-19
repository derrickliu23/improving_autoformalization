import Mathlib
import Mathlib.Data.Fin.Basic
import Mathlib.Data.List.Basic
import Mathlib.Data.Finset.Basic
import Mathlib.Tactic.Linarith

open Fin

def Board := Fin 5 × Fin 5

def addFin3 (base off : Fin 3) : Fin 5 :=
  ⟨base.val + off.val, by
    have h1 : base.val < 3 := base.is_lt
    have h2 : off.val < 3 := off.is_lt
    linarith⟩

inductive Stromino : Type where
  | hor (row : Fin 5) (start : Fin 3) : Stromino
  | ver (col : Fin 5) (start : Fin 3) : Stromino

def Stromino.squares (s : Stromino) : Finset Board :=
  match s with
  | hor row start => Finset.image (fun off => (row, addFin3 start off)) Finset.univ
  | ver col start => Finset.image (fun off => (addFin3 start off, col)) Finset.univ

def coverCount (L : List Stromino) (p : Board) : Nat :=
  (L.filter (fun s => p ∈ s.squares)).length

theorem inmo_2020_6 : ¬ ∃ (L : List Stromino) (_ : L.length = 16),
    ∀ p : Board, coverCount L p = 1 ∨ coverCount L p = 2 := by sorry
