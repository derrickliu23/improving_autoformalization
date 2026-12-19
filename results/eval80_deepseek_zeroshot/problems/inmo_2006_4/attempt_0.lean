import Mathlib

open Finset
open Fin

def block (r : Fin 8) (c : Fin 8) : Finset (Fin 9 × Fin 9) :=
  let r9 : Fin 9 := Fin.castSucc r
  let c9 : Fin 9 := Fin.castSucc c
  let r_succ : Fin 9 := Fin.succ r9
  let c_succ : Fin 9 := Fin.succ c9
  {(r9, c9), (r9, c_succ), (r_succ, c9), (r_succ, c_succ)}

theorem inmo_2006_4 (red : Finset (Fin 9 × Fin 9)) (h : red.card = 46) : 
    ∃ (r : Fin 8) (c : Fin 8), (block r c ∩ red).card ≥ 3 := by
  sorry
