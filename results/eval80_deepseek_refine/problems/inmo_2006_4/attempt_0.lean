import Mathlib

open Finset
open Fin

def board : Finset (Fin 9 × Fin 9) := Finset.univ

-- A 2x2 block with top-left corner at (i,j) where i,j ∈ Fin 8
def block (i : Fin 8) (j : Fin 8) : Finset (Fin 9 × Fin 9) :=
  {(i.castSucc, j.castSucc), (i.castSucc, j.succ), (i.succ, j.castSucc), (i.succ, j.succ)}

theorem inmo_2006_4 : ∀ (R : Finset (Fin 9 × Fin 9)), #R = 46 → ∃ (i : Fin 8) (j : Fin 8), #(block i j ∩ R) ≥ 3 := by
  sorry
