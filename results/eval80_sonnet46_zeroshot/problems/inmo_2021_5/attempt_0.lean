import Mathlib

open EuclideanGeometry

theorem inmo_2021_5
    (A B C D E : EuclideanSpace ℝ (Fin 2))
    (h_ABD : ∠ A B D = Real.pi / 6)
    (h_BCA : ∠ B C A = 5 * Real.pi / 12)
    (h_ACD : ∠ A C D = 5 * Real.pi / 36)
    (h_CD_CB : dist C D = dist C B)
    (h_E_circ : ∃ O : EuclideanSpace ℝ (Fin 2),
                dist O D = dist O A ∧ dist O A = dist O C ∧ dist O C = dist O E)
    (h_col : Collinear ℝ ({C, B, E} : Set (EuclideanSpace ℝ (Fin 2))))
    (h_E_ne_C : E ≠ C)
    : dist C E = dist B D := by
  sorry
