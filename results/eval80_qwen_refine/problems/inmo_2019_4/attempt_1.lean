import Mathlib

open scoped Nat Finset

theorem inmo_2019_4 (n M : ℕ) (hn : 0 < n) (hM : M > n ^ (n - 1)) :
    ∃ p : Fin n → ℕ,
      (∀ i : Fin n, (p i).Prime) ∧
      Pairwise (fun i j => p i ≠ p j) ∧
      ∀ k : Fin n, p k ∣ M + (k + 1) := by
  sorry
