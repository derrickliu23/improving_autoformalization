import Mathlib

theorem rmo_2016_1_6 : ∀ {α : Type*} [LinearOrderedCancelAddCommMonoid α] [NoZeroSMulDivisors ℕ α] (a : ℕ → α),
    (∀ m n, m < n → a m < a n) → (∃ (b : ℕ → α) (f : ℕ → ℕ), StrictMono f ∧ ∀ n, b n = a (f n) ∧ ∃ c r : α, r ≠ 0 ∧ ∀ k, b k = c * r ^ k) := by sorry
