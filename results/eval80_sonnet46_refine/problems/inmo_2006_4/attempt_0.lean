import Mathlib

open Finset

theorem inmo_2006_4 (S : Finset (Fin 9 × Fin 9)) (hS : S.card = 46) :
    ∃ i : Fin 8, ∃ j : Fin 8,
      3 ≤ (({(i.castSucc, j.castSucc), (i.succ, j.castSucc),
              (i.castSucc, j.succ), (i.succ, j.succ)} : Finset (Fin 9 × Fin 9)) ∩ S).card := by
  sorry
