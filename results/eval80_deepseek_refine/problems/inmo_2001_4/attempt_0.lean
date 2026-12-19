import Mathlib

theorem inmo_2001_4 :
    (∀ (f : Fin 9 → ℤ), ∃ (a b c d : Fin 9),
        a ≠ b ∧ a ≠ c ∧ a ≠ d ∧ b ≠ c ∧ b ≠ d ∧ c ≠ d ∧ 20 ∣ f a + f b - f c - f d) ∧
    (∃ (f : Fin 8 → ℤ), ∀ (a b c d : Fin 8),
        a ≠ b → a ≠ c → a ≠ d → b ≠ c → b ≠ d → c ≠ d → ¬ 20 ∣ f a + f b - f c - f d) := by
  sorry
