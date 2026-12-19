import Mathlib

noncomputable section
open Real EuclideanGeometry
open scoped Affine

variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MetricSpace P] [NormedAddTorsor V P]

theorem rmo_2013_4_5 (A B C P' H Q R : P)
    (hABC : AffineIndependent ℝ ![A, B, C])
    (hH : H = Affine.Triangle.orthocenter (⟨![A, B, C], hABC⟩ : Affine.Triangle ℝ P))
    (hP_mid : midpoint ℝ A P' ∈ line[ℝ, B, C])
    (hP_perp : inner ℝ (P' -ᵥ A) (C -ᵥ B) = 0)
    (hQ_circ : Cospherical ({A, B, P', Q} : Set P))
    (hQ_line : Q ∈ line[ℝ, B, H])
    (hQ_ne : Q ≠ B)
    (hR_circ : Cospherical ({A, C, P', R} : Set P))
    (hR_line : R ∈ line[ℝ, C, H])
    (hR_ne : R ≠ C) :
    ∠ Q P' H = ∠ H P' R ∧ ∠ P' Q H = ∠ H Q R ∧ ∠ P' R H = ∠ H R Q := by
  sorry
