import Mathlib

noncomputable section
open Real EuclideanGeometry
open scoped Affine

variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MetricSpace P] [NormedAddTorsor V P]

theorem rmo_2010_5 (A B C E F M : P)
    (hABC : AffineIndependent ℝ ![A, B, C])
    (hA : ∠ B A C = π / 3)
    (hE : Sbtw ℝ A E C)
    (hF : Sbtw ℝ A F B)
    (hEF : E ≠ F)
    (hBisBE : ∠ A B E = ∠ E B C)
    (hBisCF : ∠ A C F = ∠ F C B)
    (hmid : midpoint ℝ A M ∈ line[ℝ, E, F])
    (hperp : inner ℝ (M -ᵥ A) (F -ᵥ E) = 0) :
    Wbtw ℝ B M C := by
  sorry
