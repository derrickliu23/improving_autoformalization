import Mathlib

theorem rmo_2013_5_5 (a₁ b₁ c₁ : ℕ) :
    let a₂ := Nat.gcd b₁ c₁
    let b₂ := Nat.gcd c₁ a₁
    let c₂ := Nat.gcd a₁ b₁
    let a₃ := Nat.lcm b₂ c₂
    let b₃ := Nat.lcm c₂ a₂
    let c₃ := Nat.lcm a₂ b₂
    Nat.gcd b₃ c₃ = a₂ := by
  sorry
