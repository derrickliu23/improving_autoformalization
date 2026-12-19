import Mathlib
open EuclideanGeometry

theorem inmo_2009_1
    (A B C P M N : EuclideanSpace ℝ (Fin 2))
    (h_noncollinear : ¬ Collinear ℝ ({A, B, C} : Set _))
    (hP_interior : P ∈ interior (convexHull ℝ ({A, B, C} : Set _)))
    (h_angle_BPC : Angle B P C = π / 2)
    (h_angle_eq : Angle B A P = Angle B C P)
    (hM : M = midpoint ℝ A C)
    (hN : N = midpoint ℝ B C)
    (h_dist : dist B P = 2 * dist P M) :
    Collinear ℝ ({A, P, N} : Set _) :=
  by sorry
