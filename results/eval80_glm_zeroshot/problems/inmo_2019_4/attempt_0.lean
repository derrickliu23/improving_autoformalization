import Mathlib

theorem inmo_2019_4 (n M : ℕ) (hn : 0 < n) (hM : n ^ (n - 1) < M) :
    ∃ (p : Fin n → ℕ),
      (∀ i, Nat.Prime (p i)) ∧
      Function.Injective p ∧
      (∀ i, p i ∣ M + (i : ℕ) + 1) :=
  by sorry
