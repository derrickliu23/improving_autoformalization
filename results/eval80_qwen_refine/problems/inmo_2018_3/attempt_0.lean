import Mathlib

noncomputable section
open Real EuclideanGeometry
open scoped Affine

variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MetricSpace P] [NormedAddTorsor V P]

theorem inmo_2018_3 (Γ₁ Γ₂ : Sphere P) (O₁ O₂ A B C D E F : P)
    (hO₁ : O₁ = Γ₁.center)
    (hO₂ : O₂ = Γ₂.center)
    (hAΓ₁ : A ∈ Γ₁)
    (hAΓ₂ : A ∈ Γ₂)
    (hBΓ₁ : B ∈ Γ₁)
    (hBΓ₂ : B ∈ Γ₂)
    (hAB : A ≠ B)
    (T : Affine.Triangle ℝ P) (hT : T = ⟨![O₁, A, O₂], sorry⟩)
    (hC : C ∈ T.circumsphere ∧ C ∈ Γ₁ ∧ C ≠ A)
    (hD : D ∈ T.circumsphere ∧ D ∈ Γ₂ ∧ D ≠ A)
    (hE : E ∈ Γ₂ ∧ E ∈ line[ℝ, C, B] ∧ E ≠ B)
    (hF : F ∈ Γ₁ ∧ F ∈ line[ℝ, D, B] ∧ F ≠ B)
    (hObtuse : ∠ O₁ A O₂ > π / 2) :
    Cospherical ({C, D, E, F} : Set P) := by
  sorry
