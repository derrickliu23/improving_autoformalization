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
    (hABP : AffineIndependent ℝ ![A, B, P])
    (hACP : AffineIndependent ℝ ![A, C, P])
    (hQ : Q ∈ (⟨![A, B, P], hABP⟩ : Affine.Triangle ℝ P).circumsphere ∧
           Q ∈ line[ℝ, B, H] ∧ Q ≠ B)
    (hR : R ∈ (⟨![A, C, P], hACP⟩ : Affine.Triangle ℝ P).circumsphere ∧
           R ∈ line[ℝ, C, H] ∧ R ≠ C)
    (hPQR : AffineIndependent ℝ ![P, Q, R]) :
    H = (⟨![P, Q, R], hPQR⟩ : Affine.Triangle ℝ P).incenter := by
  sorry
