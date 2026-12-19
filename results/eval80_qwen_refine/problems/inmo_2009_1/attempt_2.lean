import Mathlib

noncomputable section
open Real EuclideanGeometry
open scoped Affine

variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MetricSpace P] [NormedAddTorsor V P]

theorem inmo_2009_1 (A B C : P) (hABC : AffineIndependent ℝ ![A, B, C])
    (P₀ : P)
    (h_interior : (line[ℝ, B, C]).SSameSide P₀ A ∧
                 (line[ℝ, C, A]).SSameSide P₀ B ∧
                 (line[ℝ, A, B]).SSameSide P₀ C)
    (h1 : ∠ B P₀ C = π / 2)
    (h2 : ∠ B A P₀ = ∠ B C P₀)
    (M N : P)
    (hM : M = midpoint ℝ A C)
    (hN : N = midpoint ℝ B C)
    (h3 : dist B P₀ = 2 * dist P₀ M) :
    Collinear ℝ ({A, P₀, N} : Set P) := by
  sorry
