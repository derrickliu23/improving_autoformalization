import Mathlib

noncomputable section
open Real EuclideanGeometry
open scoped Affine

variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MetricSpace P] [NormedAddTorsor V P]

theorem rmo_2014_5_6
    (A B C D E F I₁ I₂ I₃ : P)
    (hABC : AffineIndependent ℝ ![A, B, C])
    (hAcute : (⟨![A, B, C], hABC⟩ : Affine.Triangle ℝ P).AcuteAngled)
    (hD : D = (⟨![A, B, C], hABC⟩ : Affine.Triangle ℝ P).touchpoint ∅ 0)
    (hE : E = (⟨![A, B, C], hABC⟩ : Affine.Triangle ℝ P).touchpoint ∅ 1)
    (hF : F = (⟨![A, B, C], hABC⟩ : Affine.Triangle ℝ P).touchpoint ∅ 2)
    (h_AFE : AffineIndependent ℝ ![A, F, E])
    (h_BDF : AffineIndependent ℝ ![B, D, F])
    (h_CED : AffineIndependent ℝ ![C, E, D])
    (hI₁ : I₁ = (⟨![A, F, E], h_AFE⟩ : Affine.Triangle ℝ P).incenter)
    (hI₂ : I₂ = (⟨![B, D, F], h_BDF⟩ : Affine.Triangle ℝ P).incenter)
    (hI₃ : I₃ = (⟨![C, E, D], h_CED⟩ : Affine.Triangle ℝ P).incenter) :
    ∃ X : P, X ∈ line[ℝ, I₁, D] ∧ X ∈ line[ℝ, I₂, E] ∧ X ∈ line[ℝ, I₃, F] := by
  sorry
