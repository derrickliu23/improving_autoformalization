import Mathlib

noncomputable section
open Real EuclideanGeometry
open scoped Affine

variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MetricSpace P] [NormedAddTorsor V P]

theorem rmo_2010_5 (A B C E F M : P) (h : AffineIndependent ℝ ![A, B, C])
    (hA : ∠ B A C = π / 3)
    (hE : Wbtw ℝ A E C) (hF : Wbtw ℝ A F B)
    (hbisB : ∠ A B E = ∠ E B C)
    (hbisC : ∠ A C F = ∠ F C B)
    (hM : midpoint ℝ A M ∈ line[ℝ, E, F] ∧ inner ℝ (M -ᵥ A) (F -ᵥ E) = 0) :
    M ∈ line[ℝ, B, C] := by
  sorry
