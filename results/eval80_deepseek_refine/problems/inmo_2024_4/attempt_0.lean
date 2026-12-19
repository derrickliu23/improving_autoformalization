import Mathlib

open Finset

/-- A finite set of positive integers is called *cardinal* if it contains its own cardinality. -/
def IsCardinal (S : Finset ℕ) : Prop :=
  (∀ x ∈ S, 1 ≤ x) ∧ (card S ∈ S)

/-- A function `f : ℕ → ℕ` satisfies the condition if it maps positive integers to positive integers
and sends every cardinal set to a cardinal set under the image map. -/
def SatisfiesCondition (f : ℕ → ℕ) : Prop :=
  (∀ n, 1 ≤ n → 1 ≤ f n) ∧ (∀ S : Finset ℕ, IsCardinal S → IsCardinal (image f S))

/-- For any function `f` satisfying the condition, `f(2024)` can only be 1, 2, or 2024.
Moreover, there exist such functions attaining each of these values. -/
theorem inmo_2024_4 :
    (∀ f, SatisfiesCondition f → (f 2024 = 1 ∨ f 2024 = 2 ∨ f 2024 = 2024)) ∧
    (∃ f, SatisfiesCondition f ∧ f 2024 = 1) ∧
    (∃ f, SatisfiesCondition f ∧ f 2024 = 2) ∧
    (∃ f, SatisfiesCondition f ∧ f 2024 = 2024) := by
  sorry
