import Mathlib

open scoped Nat Finset

theorem imo_2019_4 (n M : ℕ) (hn : 0 < n) (hM : n ^ (n - 1) < M) :
    ∃ p : Fin n → ℕ, (∀ j, (p j).Prime) ∧ Function.Injective p ∧ (∀ j, p j ∣ M + j + 1) := by
  sorry
