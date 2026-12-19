import Mathlib

open scoped Nat Finset

theorem rmo_2013_5_5 (a₁ b₁ c₁ : ℕ) (a₂ b₂ c₂ a₃ b₃ c₃ : ℕ)
    (ha₂ : a₂ = Nat.gcd b₁ c₁)
    (hb₂ : b₂ = Nat.gcd c₁ a₁)
    (hc₂ : c₂ = Nat.gcd a₁ b₁)
    (ha₃ : a₃ = Nat.lcm b₂ c₂)
    (hb₃ : b₃ = Nat.lcm c₂ a₂)
    (hc₃ : c₃ = Nat.lcm a₂ b₂) :
    Nat.gcd b₃ c₃ = a₂ := by
  sorry
