import Mathlib

open Finset

-- A finite set S of positive integers is cardinal if it contains |S|
def IsCardinalSet (S : Finset ℕ) : Prop :=
  (∀ x ∈ S, 0 < x) ∧ S.card ∈ S

theorem inmo_2024_4 :
    {v : ℕ | ∃ f : ℕ → ℕ,
      (∀ x, 0 < f x) ∧
      (∀ S : Finset ℕ, IsCardinalSet S → IsCardinalSet (S.image f)) ∧
      f 2024 = v} = ({1, 2, 2024} : Set ℕ) := by sorry
