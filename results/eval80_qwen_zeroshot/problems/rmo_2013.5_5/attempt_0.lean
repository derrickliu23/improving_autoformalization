import Mathlib
open Nat

theorem rmo_2013_5_5 : ∀ (a₁ b₁ c₁ : ℕ), let a₂ := gcd b₁ c₁; let b₂ := gcd c₁ a₁; let c₂ := gcd a₁ b₁; let a₃ := lcm b₂ c₂; let b₃ := lcm c₂ a₂; let c₃ := lcm a₂ b₂; gcd b₃ c₃ = a₂ := by sorry
