import Mathlib

theorem inmo_2008_4 (f : ℤ × ℤ → Fin 3)
    (hred : f (0, 0) = 0)
    (hblue : f (0, 1) = 1)
    (hgreen : ∃ p : ℤ × ℤ, f p = 2) :
    ∃ A B C : ℤ × ℤ,
      f A ≠ f B ∧ f B ≠ f C ∧ f A ≠ f C ∧
      (((B.1 - A.1) * (C.1 - A.1) + (B.2 - A.2) * (C.2 - A.2) = 0 ∧ B ≠ A ∧ C ≠ A ∧ B ≠ C) ∨
       ((A.1 - B.1) * (C.1 - B.1) + (A.2 - B.2) * (C.2 - B.2) = 0 ∧ A ≠ B ∧ C ≠ B ∧ A ≠ C) ∨
       ((A.1 - C.1) * (B.1 - C.1) + (A.2 - C.2) * (B.2 - C.2) = 0 ∧ A ≠ C ∧ B ≠ C ∧ A ≠ B)) := by
  sorry
