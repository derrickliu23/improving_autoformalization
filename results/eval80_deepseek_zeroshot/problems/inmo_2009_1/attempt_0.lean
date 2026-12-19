import Mathlib
open EuclideanGeometry
open Set

theorem inmo_2009_1 (A B C P : EuclideanSpace ℝ (Fin 2))
    (h_triangle : ¬ Collinear ℝ ({A, B, C} : Set (EuclideanSpace ℝ (Fin 2))))
    (h_int : P ∈ interior (convexHull ℝ ({A, B, C} : Set (EuclideanSpace ℝ (Fin 2)))))
    (h_angle1 : ∠ B P C = π/2)
    (h_angle2 : ∠ B A P = ∠ B C P)
    (h_dist : dist B P = 2 * dist P (midpoint ℝ A C)) :
    Collinear ℝ ({A, P, midpoint ℝ B C} : Set (EuclideanSpace ℝ (Fin 2))) := by
  sorry
