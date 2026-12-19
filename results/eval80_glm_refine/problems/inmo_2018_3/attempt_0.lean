import Mathlib

noncomputable section
open Real EuclideanGeometry
open scoped Affine

variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MetricSpace P] [NormedAddTorsor V P]

theorem inmo_2018_3 (O₁ O₂ A B C D E F : P) (Γ₁ Γ₂ : Sphere P)
    (hO₁ : Γ₁.center = O₁) (hO₂ : Γ₂.center = O₂)
    (hA₁ : A ∈ Γ₁) (hA₂ : A ∈ Γ₂)
    (hB₁ : B ∈ Γ₁) (hB₂ : B ∈ Γ₂)
    (hAB : A ≠ B)
    (hObtuse : π / 2 < ∠ O₁ A O₂)
    (hInd : AffineIndependent ℝ ![O₁, A, O₂])
    (hC : C ∈ Γ₁ ∧ C ∈ (⟨![O₁, A, O₂], hInd⟩ : Affine.Triangle ℝ P).circumsphere ∧ C ≠ A)
    (hD : D ∈ Γ₂ ∧ D ∈ (⟨![O₁, A, O₂], hInd⟩ : Affine.Triangle ℝ P).circumsphere ∧ D ≠ A)
    (hE : Collinear ℝ {C, B, E} ∧ E ∈ Γ₂ ∧ E ≠ B)
    (hF : Collinear ℝ {D, B, F} ∧ F ∈ Γ₁ ∧ F ≠ B) :
    Cospherical ({C, D, E, F} : Set P) := by
  sorry
