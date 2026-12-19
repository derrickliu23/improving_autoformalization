import Mathlib

noncomputable section
open Real EuclideanGeometry
open scoped Affine

variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MetricSpace P] [NormedAddTorsor V P]

theorem inmo_2009_1 (A B C : P) (hABC : AffineIndependent ℝ ![A, B, C])
    (P : P) (hP : P ∈ interior (convexHull ℝ {A, B, C}))
    (h1 : ∠ B P C = π / 2)
    (h2 : ∠ B A P = ∠ B C P)
    (M N : P)
    (hM : M = midpoint ℝ A C)
    (hN : N = midpoint ℝ B C)
    (h3 : dist B P = 2 * dist P M) :
    Collinear ℝ ({A, P, N} : Set P) := by
  sorry
