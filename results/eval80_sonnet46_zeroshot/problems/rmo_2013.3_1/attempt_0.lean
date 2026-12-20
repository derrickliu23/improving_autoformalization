import Mathlib

theorem rmo_2013_3_1 :
    (Finset.filter (fun t : Fin 8 → Fin 10 =>
      1 ≤ (t 0).val ∧ ∑ i : Fin 8, (t i).val = 4)
      Finset.univ).card = 120 := by sorry
