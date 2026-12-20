import Mathlib

theorem inmo_2019_4 (n M : ℕ) (hn : 0 < n) (hM : 0 < M) (h : n ^ (n - 1) < M) :
    ∃ p : Fin n → ℕ, (∀ i, Nat.Prime (p i)) ∧
    Function.Injective p ∧
    (∀ i : Fin n, p i ∣ M + (i.val + 1)) := by sorry
