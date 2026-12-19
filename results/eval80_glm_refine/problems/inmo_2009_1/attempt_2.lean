import Mathlib

noncomputable section
open Real EuclideanGeometry
open scoped Affine

variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MetricSpace P] [NormedAddTorsor V P]

theorem inmo_2009_1 (A B C P₁ M N : P)
    (hABC : ¬ Collinear ℝ ({A, B, C} : Set P))
    (hP : (line[ℝ, B, C]).SSameSide A P₁ ∧
          (line[ℝ, C, A]).SSameSide B P₁ ∧
          (line[ℝ, A, B]).SSameSide C P₁)
    (hBPC : ∠ B P₁ C = π / 2)
    (hangle : ∠ B A P₁ = ∠ B C P₁)
    (hM : M = midpoint ℝ A C)
    (hN : N = midpoint ℝ B C)
    (hBP : dist B P₁ = 2 * dist P₁ M) :
    Collinear ℝ ({A, P₁, N} : Set P) := by
  sorry
