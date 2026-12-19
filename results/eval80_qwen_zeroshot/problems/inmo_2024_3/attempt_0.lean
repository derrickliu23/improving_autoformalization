import Mathlib

theorem inmo_2024_3 : 
  ∀ (p : ℕ) [Fact p.Prime] (hp : p ≠ 2) (a b c : ℤ), 
    p ∣ a^2023 + b^2023 → 
    p ∣ b^2024 + c^2024 → 
    p ∣ c^2025 + a^2025 → 
    p ∣ a ∧ p ∣ b ∧ p ∣ c := by sorry
