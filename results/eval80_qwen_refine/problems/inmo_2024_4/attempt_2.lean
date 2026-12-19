import Mathlib

open Finset

def CardinalSet (S : Finset ℕ) : Prop :=
  (∀ x ∈ S, x ≥ 1) ∧ S.card ∈ S

theorem inmo_2024_4 :
    ∀ (f : ℕ → ℕ),
      (∀ (S : Finset ℕ), CardinalSet S → CardinalSet (S.image f)) →
        f 2024 = 1 ∨ f 2024 = 2 ∨ f 2024 = 2024 :=
by sorry
