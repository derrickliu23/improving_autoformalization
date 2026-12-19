import Mathlib

noncomputable section
open Real EuclideanGeometry
open scoped Affine

variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MetricSpace P] [NormedAddTorsor V P]

theorem rmo_2010_5 (A B C E F M : P)
    (hA : ∠ B A C = π / 3)
    (hE : Sbtw ℝ A E C ∧ ∠ A B E = ∠ E B C)
    (hF : Sbtw ℝ A F B ∧ ∠ A C F = ∠ F C B)
    (hM : midpoint ℝ A M ∈ line[ℝ, E, F] ∧ inner ℝ (M -ᵥ A) (F -ᵥ E) = 0) :
    M ∈ line[ℝ, B, C] := by
  sorry
