import Mathlib

open Finset

def IsCardinalSet (S : Finset ℕ) : Prop :=
  (∀ x ∈ S, 0 < x) ∧ S.card ∈ S

def ValidFunction (f : ℕ → ℕ) : Prop :=
  ∀ S : Finset ℕ, IsCardinalSet S → IsCardinalSet (S.image f)

theorem inmo_2024_4 :
    {f 2024 | f : ℕ → ℕ, ValidFunction f} = ({1, 2, 2024} : Set ℕ) := by sorry
