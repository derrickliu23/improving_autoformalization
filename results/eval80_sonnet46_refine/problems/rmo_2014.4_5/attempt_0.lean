import Mathlib

noncomputable section
open Real EuclideanGeometry
open scoped Affine

variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MetricSpace P] [NormedAddTorsor V P]

theorem rmo_2014_4_5 (A B C D E F I : P)
    (hABC : AffineIndependent ℝ ![A, B, C])
    (hacute : (⟨![A, B, C], hABC⟩ : Affine.Triangle ℝ P).AcuteAngled)
    (hI : I = (⟨![A, B, C], hABC⟩ : Affine.Triangle ℝ P).incenter)
    (hD : D = (⟨![A, B, C], hABC⟩ : Affine.Triangle ℝ P).touchpoint ∅ 0)
    (hABD : AffineIndependent ℝ ![A, B, D])
    (hACD : AffineIndependent ℝ ![A, C, D])
    (hE : E = (⟨![A, B, D], hABD⟩ : Affine.Triangle ℝ P).touchpoint ∅ 2)
    (hF : F = (⟨![A, C, D], hACD⟩ : Affine.Triangle ℝ P).touchpoint ∅ 0)
    : Cospherical ({B, E, I, F} : Set P) := by
  sorry
