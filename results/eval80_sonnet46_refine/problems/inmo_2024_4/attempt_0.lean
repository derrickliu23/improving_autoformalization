import Mathlib

open Finset

-- A finite set S of positive integers is cardinal if it contains its own cardinality
def IsCardinalFinset (S : Finset ℕ) : Prop :=
  (∀ x ∈ S, 0 < x) ∧ S.card ∈ S

theorem inmo_2024_4 :
    {v : ℕ | ∃ f : ℕ → ℕ,
      (∀ n : ℕ, 0 < n → 0 < f n) ∧
      (∀ S : Finset ℕ, IsCardinalFinset S → IsCardinalFinset (S.image f)) ∧
      f 2024 = v} = ({1, 2, 2024} : Set ℕ) := by
  sorry
