import Mathlib

noncomputable section
open Real EuclideanGeometry
open scoped Affine

variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MetricSpace P] [NormedAddTorsor V P]

theorem rmo_2013_4_5 (A B C H P' Q R : P)
    (hABC : AffineIndependent ℝ ![A, B, C])
    (hH : H = Affine.Triangle.orthocenter (⟨![A, B, C], hABC⟩ : Affine.Triangle ℝ P))
    -- P' is the reflection of A with respect to line BC
    (hP'_mid : midpoint ℝ A P' ∈ line[ℝ, B, C])
    (hP'_perp : inner ℝ (P' -ᵥ A) (C -ᵥ B) = 0)
    -- Γ₁ is the circumcircle of triangle ABP'
    (Γ₁ : Sphere P)
    (hΓ₁A : A ∈ Γ₁) (hΓ₁B : B ∈ Γ₁) (hΓ₁P' : P' ∈ Γ₁)
    -- Q is the second intersection of Γ₁ with line BH
    (hQΓ₁ : Q ∈ Γ₁) (hQBH : Q ∈ line[ℝ, B, H]) (hQneB : Q ≠ B)
    -- Γ₂ is the circumcircle of triangle ACP'
    (Γ₂ : Sphere P)
    (hΓ₂A : A ∈ Γ₂) (hΓ₂C : C ∈ Γ₂) (hΓ₂P' : P' ∈ Γ₂)
    -- R is the second intersection of Γ₂ with line CH
    (hRΓ₂ : R ∈ Γ₂) (hRCH : R ∈ line[ℝ, C, H]) (hRneC : R ≠ C)
    -- P'QR is a non-degenerate triangle
    (hPQR : AffineIndependent ℝ ![P', Q, R]) :
    H = (⟨![P', Q, R], hPQR⟩ : Affine.Triangle ℝ P).incenter := by
  sorry
