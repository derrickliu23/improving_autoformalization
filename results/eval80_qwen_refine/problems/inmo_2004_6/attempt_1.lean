import Mathlib

open Finset

theorem inmo_2004_6 : 
    Odd (Set.ncard { f : Fin 5 → ℕ | 
      (∀ i, 1 ≤ f i) ∧ 
      (∏ i : Fin 5, f i) = 5 * ∑ j : Fin 5, ∏ i in (univ : Finset (Fin 5)).erase j, f i }) := by 
  sorry
