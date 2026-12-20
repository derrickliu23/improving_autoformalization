import Mathlib

theorem inmo_2008_4 (col : ℤ × ℤ → Fin 3)
    (hred : col (0, 0) = 0)
    (hblue : col (0, 1) = 1)
    (hgreen : ∃ p : ℤ × ℤ, col p = 2) :
    ∃ A B C : ℤ × ℤ,
      col A ≠ col B ∧ col B ≠ col C ∧ col A ≠ col C ∧
      (B.1 - A.1) * (C.2 - A.2) - (B.2 - A.2) * (C.1 - A.1) ≠ 0 ∧
      ((A.1 - B.1) * (C.1 - B.1) + (A.2 - B.2) * (C.2 - B.2) = 0 ∨
       (B.1 - A.1) * (C.1 - A.1) + (B.2 - A.2) * (C.2 - A.2) = 0 ∨
       (A.1 - C.1) * (B.1 - C.1) + (A.2 - C.2) * (B.2 - C.2) = 0) := by
  sorry
