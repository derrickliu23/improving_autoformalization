import Mathlib

theorem inmo_2001_4 :
    (∀ (f : Fin 9 → ℤ), ∃ (i j k l : Fin 9),
      i ≠ j ∧ i ≠ k ∧ i ≠ l ∧ j ≠ k ∧ j ≠ l ∧ k ≠ l ∧
      (20 : ℤ) ∣ (f i + f j - f k - f l)) ∧
    (∃ (g : Fin 8 → ℤ), ∀ (i j k l : Fin 8),
      i ≠ j → i ≠ k → i ≠ l → j ≠ k → j ≠ l → k ≠ l →
      ¬ (20 : ℤ) ∣ (g i + g j - g k - g l)) := by
  sorry
