import Mathlib

open EuclideanGeometry

theorem rmo_2010_5
    (A B C E F M : EuclideanSpace ℝ (Fin 2))
    (hABC : ¬Collinear ℝ ({A, B, C} : Set (EuclideanSpace ℝ (Fin 2))))
    (hA : ∠ B A C = Real.pi / 3)
    (hE_on_AC : E ∈ segment ℝ A C)
    (hF_on_AB : F ∈ segment ℝ A B)
    (hBE_bisector : ∠ A B E = ∠ E B C)
    (hCF_bisector : ∠ A C F = ∠ F C B)
    (hEF : E ≠ F)
    (hM_mid : midpoint ℝ A M ∈ affineSpan ℝ ({E, F} : Set (EuclideanSpace ℝ (Fin 2))))
    (hM_perp : ⟪M - A, F - E⟫_ℝ = 0)
    : Collinear ℝ ({M, B, C} : Set (EuclideanSpace ℝ (Fin 2))) := by sorry
