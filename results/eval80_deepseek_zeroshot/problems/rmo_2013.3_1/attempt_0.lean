import Mathlib
open Finset

def valid_digit_functions : Finset (Fin 8 → ℕ) :=
  (Finset.pi (Finset.univ : Finset (Fin 8)) (λ _ => Finset.range 5)).filter
    (fun f => f 0 ≥ 1 ∧ (∑ i : Fin 8, f i) = 4)

theorem rmo_2013_3_1 : valid_digit_functions.card = 120 := by sorry
