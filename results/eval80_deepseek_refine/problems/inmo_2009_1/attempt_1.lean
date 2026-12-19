import Mathlib

noncomputable section
open Real EuclideanGeometry
open scoped Affine

variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MetricSpace P] [NormedAddTorsor V P]

theorem inmo_2009_1 (A B C P₀ M N : P) (hABC : ¬ Collinear ℝ ({A, B, C} : Set P))
    (hP1 : (line[ℝ, A, B]).SSameSide P₀ C)
    (hP2 : (line[ℝ, B, C]).SSameSide P₀ A)
    (hP3 : (line[ℝ, C, A]).SSameSide P₀ B)
    (h1 : ∠ B P₀ C = π / 2) (h2 : ∠ B A P₀ = ∠ B C P₀)
    (hM : M = midpoint ℝ A C) (hN : N = midpoint ℝ B C) (h3 : dist B P₀ = 2 * dist P₀ M) :
    Collinear ℝ ({A, P₀, N} : Set P) := by
  sorry
