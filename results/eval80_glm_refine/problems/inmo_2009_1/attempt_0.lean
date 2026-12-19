import Mathlib

noncomputable section
open Real EuclideanGeometry
open scoped Affine

variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MetricSpace P] [NormedAddTorsor V P]

theorem inmo_2009_1 (A B C P M N : P)
    (hABC : ¬ Collinear ℝ ({A, B, C} : Set P))
    (hP : P ∈ interior (convexHull ℝ ({A, B, C} : Set P)))
    (hBPC : ∠ B P C = π / 2)
    (hangle : ∠ B A P = ∠ B C P)
    (hM : M = midpoint ℝ A C)
    (hN : N = midpoint ℝ B C)
    (hBP : dist B P = 2 * dist P M) :
    Collinear ℝ ({A, P, N} : Set P) := by
  sorry
