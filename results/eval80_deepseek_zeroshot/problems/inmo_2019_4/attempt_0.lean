import Mathlib

open Nat

theorem inmo_2019_4 (n M : ℕ) (hn : n > 0) (ineq : M > n ^ (n - 1)) :
    ∃ (p : Fin n → ℕ), (∀ i, Nat.Prime (p i)) ∧ (∀ i, (p i) ∣ M + (↑i + 1)) ∧ Function.Injective p := by
  sorry
