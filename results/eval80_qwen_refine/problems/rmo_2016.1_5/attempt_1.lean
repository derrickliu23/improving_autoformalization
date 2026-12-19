import Mathlib

noncomputable section
open Real EuclideanGeometry
open scoped Affine

variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MetricSpace P] [NormedAddTorsor V P]

theorem rmo_2016_1_5 (A B C G X Y : P)
    (hABC : AffineIndependent ℝ ![A, B, C])
    (hG : G = Finset.univ.centroid ℝ ![A, B, C])
    (hAGB : AffineIndependent ℝ ![A, G, B])
    (hAGC : AffineIndependent ℝ ![A, G, C])
    (hX : X ≠ B ∧ X ≠ C ∧ X ∈ line[ℝ, B, C] ∧ X ∈ (⟨![A, G, B], hAGB⟩ : Affine.Triangle ℝ P).circumsphere)
    (hY : Y ≠ B ∧ Y ≠ C ∧ Y ∈ line[ℝ, B, C] ∧ Y ∈ (⟨![A, G, C], hAGC⟩ : Affine.Triangle ℝ P).circumsphere) :
    G = Finset.univ.centroid ℝ ![A, X, Y] := by
  sorry
