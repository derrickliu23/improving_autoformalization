import Mathlib

open Function Set

def isCardinal (S : Set ℕ) : Prop := S.Finite ∧ S.Nonempty ∧ S.card ∈ S

def imageOfFunction (f : ℕ → ℕ) (S : Set ℕ) : Set ℕ := { y | ∃ x ∈ S, f x = y }

theorem inmo_2024_4 : 
  (∀ f : ℕ → ℕ, (∀ S : Set ℕ, isCardinal S → isCardinal (imageOfFunction f S)) → 
    f 2024 = 1 ∨ f 2024 = 2 ∨ f 2024 = 2024) ∧
  (∃ f₁ : ℕ → ℕ, (∀ S : Set ℕ, isCardinal S → isCardinal (imageOfFunction f₁ S)) ∧ f₁ 2024 = 1) ∧
  (∃ f₂ : ℕ → ℕ, (∀ S : Set ℕ, isCardinal S → isCardinal (imageOfFunction f₂ S)) ∧ f₂ 2024 = 2) ∧
  (∃ f₃ : ℕ → ℕ, (∀ S : Set ℕ, isCardinal S → isCardinal (imageOfFunction f₃ S)) ∧ f₃ 2024 = 2024) :=
by sorry
