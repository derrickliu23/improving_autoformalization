import Mathlib

def condition : ℕ × ℕ × ℕ × ℕ × ℕ → Prop :=
  λ (a, b, c, d, e) => a > 0 ∧ b > 0 ∧ c > 0 ∧ d > 0 ∧ e > 0 ∧
    a * b * c * d * e = 5 * (b * c * d * e + a * c * d * e + a * b * d * e + a * b * c * e + a * b * c * d)

theorem inmo_2004_6 : ∃ k : ℕ, Nat.card { p : ℕ × ℕ × ℕ × ℕ × ℕ | condition p } = 2 * k + 1 := by sorry
