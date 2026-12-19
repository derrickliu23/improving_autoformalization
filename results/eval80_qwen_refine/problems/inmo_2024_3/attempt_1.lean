import Mathlib

open scoped Nat

theorem inmo_2024_3 (p : ℕ) (hp : p.Prime) (htwo : 2 ≠ p) (a b c : ℤ)
    (h1 : (p : ℤ) ∣ a ^ 2023 + b ^ 2023)
    (h2 : (p : ℤ) ∣ b ^ 2024 + c ^ 2024)
    (h3 : (p : ℤ) ∣ c ^ 2025 + a ^ 2025) :
    (p : ℤ) ∣ a ∧ (p : ℤ) ∣ b ∧ (p : ℤ) ∣ c :=
  by sorry
