import Mathlib

noncomputable section
open Real EuclideanGeometry
open scoped Affine

variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MetricSpace P] [NormedAddTorsor V P]

theorem rmo_2013_4_5 (A B C H P Q R : P)
    (hABC : AffineIndependent ℝ ![A, B, C])
    (hH : H = Affine.Triangle.orthocenter (⟨![A, B, C], hABC⟩ : Affine.Triangle ℝ P))
    (hP : P = reflection (line[ℝ, B, C]) A)
    (hQ : Q ∈ (Affine.Triangle.orthocenter (⟨![A, B, P], sorry⟩ : Affine.Triangle ℝ P)).circumsphere ∧
           Q ∈ line[ℝ, B, H] ∧ Q ≠ B)
    (hR : R ∈ (Affine.Triangle.orthocenter (⟨![A, C, P], sorry⟩ : Affine.Triangle ℝ P)).circumsphere ∧
           R ∈ line[ℝ, C, H] ∧ R ≠ C) :
    H = (⟨![P, Q, R], sorry⟩ : Affine.Triangle ℝ P).incenter := by
  sorry
