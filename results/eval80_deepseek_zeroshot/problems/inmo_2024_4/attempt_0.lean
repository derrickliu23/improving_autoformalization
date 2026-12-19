import Mathlib
open Set

def IsCardinal (S : Set ℕ) : Prop :=
  S.Finite ∧ Set.ncard S ∈ S ∧ ∀ x ∈ S, 1 ≤ x

def IsGood (f : ℕ → ℕ) : Prop :=
  (∀ n, 1 ≤ n → 1 ≤ f n) ∧ (∀ S, IsCardinal S → IsCardinal (f '' S))

theorem inmo_2024_4 : {k | ∃ (f : ℕ → ℕ), IsGood f ∧ f 2024 = k} = ({1, 2, 2024} : Set ℕ) := by
  sorry
