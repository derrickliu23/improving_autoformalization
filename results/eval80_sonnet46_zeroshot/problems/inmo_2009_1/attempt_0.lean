import Mathlib

open EuclideanGeometry Real

theorem inmo_2009_1
    (A B C P M N : EuclideanSpace ℝ (Fin 2))
    (hTriangle : ¬Collinear ℝ ({A, B, C} : Set (EuclideanSpace ℝ (Fin 2))))
    (hInterior : P ∈ interior (convexHull ℝ ({A, B, C} : Set (EuclideanSpace ℝ (Fin 2)))))
    (hBPC : angle B P C = π / 2)
    (hAngle : angle B A P = angle B C P)
    (hM : M = midpoint ℝ A C)
    (hN : N = midpoint ℝ B C)
    (hBP2PM : dist B P = 2 * dist P M) :
    Collinear ℝ ({A, P, N} : Set (EuclideanSpace ℝ (Fin 2))) := by sorry
