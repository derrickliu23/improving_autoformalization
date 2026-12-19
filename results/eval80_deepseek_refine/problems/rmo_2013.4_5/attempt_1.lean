import Mathlib

noncomputable section
open Real EuclideanGeometry
open scoped Affine

variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MetricSpace P] [NormedAddTorsor V P]

theorem rmo_2013_4_5 (A B C H P' Q R : P)
  (hABC : AffineIndependent ℝ ![A, B, C])
  (hH : H = Affine.Triangle.orthocenter (⟨![A, B, C], hABC⟩ : Affine.Triangle ℝ P))
  (hP'_mid : midpoint ℝ A P' ∈ line[ℝ, B, C])
  (hP'_perp : inner ℝ (P' -ᵥ A) (C -ᵥ B) = 0)
  (hABP' : AffineIndependent ℝ ![A, B, P'])
  (hACP' : AffineIndependent ℝ ![A, C, P'])
  (hBH : B ≠ H)
  (hQ1 : Q ∈ line[ℝ, B, H])
  (hQ2 : Q ∈ (⟨![A, B, P'], hABP'⟩ : Affine.Triangle ℝ P).circumsphere)
  (hQ3 : Q ≠ B)
  (hCH : C ≠ H)
  (hR1 : R ∈ line[ℝ, C, H])
  (hR2 : R ∈ (⟨![A, C, P'], hACP'⟩ : Affine.Triangle ℝ P).circumsphere)
  (hR3 : R ≠ C)
  (hPQR : AffineIndependent ℝ ![P', Q, R]) :
  H = (⟨![P', Q, R], hPQR⟩ : Affine.Triangle ℝ P).incenter := by
  sorry
