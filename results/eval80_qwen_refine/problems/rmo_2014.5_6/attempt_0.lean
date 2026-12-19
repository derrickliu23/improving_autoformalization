import Mathlib

noncomputable section
open Real EuclideanGeometry
open scoped Affine

variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MetricSpace P] [NormedAddTorsor V P]

theorem rmo_2014_5_6 (A B C : P) (hTriangle : AffineIndependent ℝ ![A, B, C])
    (hAcute : ∀ X ∈ ({A, B, C} : Set P), ∠ (otherPoint X B C) X (otherPoint X A B) < π / 2)
    (D E F : P) (T : Affine.Triangle ℝ P := ⟨![A, B, C], hTriangle⟩)
    (hD : D = T.touchpoint ∅ 0) (hE : E = T.touchpoint ∅ 1) (hF : F = T.touchpoint ∅ 2)
    (I₁ I₂ I₃ : P)
    (hI₁ : I₁ = (⟨![A, F, E], affineIndependent_of_not_collinear_angle_pos ... ⟩ : Affine.Triangle ℝ P).incenter)
    (hI₂ : I₂ = (⟨![B, D, F], affineIndependent_of_not_collinear_angle_pos ... ⟩ : Affine.Triangle ℝ P).incenter)
    (hI₃ : I₃ = (⟨![C, E, D], affineIndependent_of_not_collinear_angle_pos ... ⟩ : Affine.Triangle ℝ P).incenter) :
    ∃ X : P, X ∈ line[ℝ, I₁, D] ∧ X ∈ line[ℝ, I₂, E] ∧ X ∈ line[ℝ, I₃, F] := by
  sorry
