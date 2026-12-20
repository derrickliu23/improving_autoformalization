import Mathlib

noncomputable section
open Real EuclideanGeometry
open scoped Affine

variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MetricSpace P] [NormedAddTorsor V P]

theorem inmo_2009_1 (A B C Q M N : P)
    (hABC : AffineIndependent ℝ ![A, B, C])
    (hQ_int1 : (line[ℝ, A, B]).SSameSide Q C)
    (hQ_int2 : (line[ℝ, B, C]).SSameSide Q A)
    (hQ_int3 : (line[ℝ, C, A]).SSameSide Q B)
    (hBQC : ∠ B Q C = π / 2)
    (hangle : ∠ B A Q = ∠ B C Q)
    (hM : M = midpoint ℝ A C)
    (hN : N = midpoint ℝ B C)
    (hBQ : dist B Q = 2 * dist Q M) :
    Collinear ℝ ({A, Q, N} : Set P) := by
  sorry
