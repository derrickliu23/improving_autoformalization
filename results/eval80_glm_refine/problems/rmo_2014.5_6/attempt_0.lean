import Mathlib

noncomputable section
open Real EuclideanGeometry
open scoped Affine

variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MetricSpace P] [NormedAddTorsor V P]

theorem rmo_2014_5_6 (A B C D E F I1 I2 I3 : P)
    (hABC : AffineIndependent ℝ ![A, B, C])
    (hacute : (⟨![A, B, C], hABC⟩ : Affine.Triangle ℝ P).AcuteAngled)
    (hD : D = (⟨![A, B, C], hABC⟩ : Affine.Triangle ℝ P).touchpoint ∅ 0)
    (hE : E = (⟨![A, B, C], hABC⟩ : Affine.Triangle ℝ P).touchpoint ∅ 1)
    (hF : F = (⟨![A, B, C], hABC⟩ : Affine.Triangle ℝ P).touchpoint ∅ 2)
    (hAFE : AffineIndependent ℝ ![A, F, E])
    (hBDF : AffineIndependent ℝ ![B, D, F])
    (hCED : AffineIndependent ℝ ![C, E, D])
    (hI1 : I1 = (⟨![A, F, E], hAFE⟩ : Affine.Triangle ℝ P).incenter)
    (hI2 : I2 = (⟨![B, D, F], hBDF⟩ : Affine.Triangle ℝ P).incenter)
    (hI3 : I3 = (⟨![C, E, D], hCED⟩ : Affine.Triangle ℝ P).incenter) :
    ∃ X : P, X ∈ line[ℝ, I1, D] ∧ X ∈ line[ℝ, I2, E] ∧ X ∈ line[ℝ, I3, F] := by
  sorry
