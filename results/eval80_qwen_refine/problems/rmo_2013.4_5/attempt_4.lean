import Mathlib

noncomputable section
open Real EuclideanGeometry
open scoped Affine

variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MetricSpace P] [NormedAddTorsor V P]

theorem rmo_2013_4_5 [Fact (Module.finrank ℝ V = 2)] (A B C H Ap Q R : P)
    (hABC : AffineIndependent ℝ ![A, B, C])
    (hH : H = Affine.Triangle.orthocenter (⟨![A, B, C], hABC⟩ : Affine.Triangle ℝ P))
    (hAp_mid : midpoint ℝ A Ap ∈ line[ℝ, B, C])
    (hAp_perp : inner ℝ (Ap -ᵥ A) (C -ᵥ B) = 0)
    (hABAp : AffineIndependent ℝ ![A, B, Ap])
    (hACAp : AffineIndependent ℝ ![A, C, Ap])
    (hQ : Q ∈ (⟨![A, B, Ap], hABAp⟩ : Affine.Triangle ℝ P).circumsphere ∧
           Q ∈ line[ℝ, B, H] ∧ Q ≠ B)
    (hR : R ∈ (⟨![A, C, Ap], hACAp⟩ : Affine.Triangle ℝ P).circumsphere ∧
           R ∈ line[ℝ, C, H] ∧ R ≠ C)
    (hPQR : AffineIndependent ℝ ![Ap, Q, R]) :
    H = (⟨![Ap, Q, R], hPQR⟩ : Affine.Triangle ℝ P).incenter := by
  sorry
