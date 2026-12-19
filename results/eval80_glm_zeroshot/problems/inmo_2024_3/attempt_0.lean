import Mathlib
open Nat

theorem inmo_2024_3 (p : ℕ) (hp : Prime p) (hp_odd : Odd p) (a b c : ℤ)
    (h1 : p ∣ a ^ 2023 + b ^ 2023)
    (h2 : p ∣ b ^ 2024 + c ^ 2024)
    (h3 : p ∣ c ^ 2025 + a ^ 2025) :
    p ∣ a ∧ p ∣ b ∧ p ∣ c := by sorry
