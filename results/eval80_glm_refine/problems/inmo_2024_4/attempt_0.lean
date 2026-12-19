import Mathlib

open Finset

/-- A cardinal set is a finite set of positive integers containing its own cardinality. -/
def CardinalSet (S : Finset ℕ) : Prop := 
  S.card ∈ S ∧ ∀ x ∈ S, 0 < x

/-- A function preserves cardinality if the image of any cardinal set is also cardinal. -/
def PreservesCardinality (f : ℕ → ℕ) : Prop :=
  ∀ S : Finset ℕ, CardinalSet S → CardinalSet (S.image f)

/-- A function is positive if it maps positive integers to positive integers. -/
def PositiveMap (f : ℕ → ℕ) : Prop := 
  ∀ n : ℕ, 0 < n → 0 < f n

/-- The only possible values for f(2024) are 1, 2, and 2024, and each is achievable. -/
theorem inmo_2024_4 :
    (∀ f : ℕ → ℕ, PositiveMap f → PreservesCardinality f → f 2024 ∈ ({1, 2, 2024} : Finset ℕ)) ∧
    (∃ f : ℕ → ℕ, PositiveMap f ∧ PreservesCardinality f ∧ f 2024 = 1) ∧
    (∃ f : ℕ → ℕ, PositiveMap f ∧ PreservesCardinality f ∧ f 2024 = 2) ∧
    (∃ f : ℕ → ℕ, PositiveMap f ∧ PreservesCardinality f ∧ f 2024 = 2024) := by sorry
