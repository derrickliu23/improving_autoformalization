import Mathlib

open scoped Nat Finset

theorem inmo_2019_4 (n M : ℕ) (hn : 0 < n) (hM : M > n ^ (n - 1)) :
    ∃ p : Fin n → ℕ, (∀ i, (p i).Prime) ∧ Pairwise (fun i j => p i ≠ p j) ∧
      ∀ j, 1 ≤ (j : ℕ) ∧ (j : ℕ) ≤ n → p (j - 1) ∣ M + j := by
  sorry
