import Mathlib
open Finset

def block (c : Fin 8 × Fin 8) : Finset (Fin 9 × Fin 9) :=
  let i := Fin.castSucc c.1
  let j := Fin.castSucc c.2
  {(i, j), (i + 1, j), (i, j + 1), (i + 1, j + 1)}

theorem inmo_2006_4 (red : Finset (Fin 9 × Fin 9)) (hred : red.card = 46) :
    ∃ c : Fin 8 × Fin 8, (red ∩ block c).card ≥ 3 := by sorry
