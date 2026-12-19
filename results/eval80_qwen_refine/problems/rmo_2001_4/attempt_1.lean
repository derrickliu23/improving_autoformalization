import Mathlib

open Finset

theorem rmo_2001_4 :
    ∀ (n : ℕ) (hn : Odd n) (a : Fin n → Fin n → ℕ),
      (∀ i, ∀ j₁ j₂ : Fin n, a i j₁ = a i j₂ → j₁ = j₂) ∧
      (∀ i j, a i j ∈ Icc 1 n) ∧
      (∀ i j, a i j = a j i) →
      ∀ k ∈ Icc 1 n, ∃ i, a i i = k := by
  sorry
