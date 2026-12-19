import Mathlib

noncomputable section
open Real EuclideanGeometry
open scoped Affine

variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MetricSpace P] [NormedAddTorsor V P]

theorem rmo_2014_5_6 (A B C : P) (hTriangle : AffineIndependent ℝ ![A, B, C])
    (hAcuteA : ∠ B A C < π / 2) (hAcuteB : ∠ A B C < π / 2) (hAcuteC : ∠ B C A < π / 2)
    (D E F : P) (T : Affine.Triangle ℝ P := ⟨![A, B, C], hTriangle⟩)
    (hD : D = T.touchpoint ∅ 0) (hE : E = T.touchpoint ∅ 1) (hF : F = T.touchpoint ∅ 2)
    (hAFE : AffineIndependent ℝ ![A, F, E]) (hBDF : AffineIndependent ℝ ![B, D, F]) (hCED : AffineIndependent ℝ ![C, E, D])
    (I₁ I₂ I₃ : P)
    (hI₁ : I₁ = (⟨![A, F, E], hAFE⟩ : Affine.Triangle ℝ P).incenter)
    (hI₂ : I₂ = (⟨![B, D, F], hBDF⟩ : Affine.Triangle ℝ P).incenter)
    (hI₃ : I₃ = (⟨![C, E, D], hCED⟩ : Affine.Triangle ℝ P).incenter) :
    ∃ X : P, X ∈ line[ℝ, I₁, D] ∧ X ∈ line[ℝ, I₂, E] ∧ X ∈ line[ℝ, I₃, F] := by
  sorry
