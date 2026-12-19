import Mathlib

noncomputable section
open Real EuclideanGeometry
open scoped Affine

variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MetricSpace P] [NormedAddTorsor V P]

theorem inmo_2018_3 [Fact (Module.finrank ℝ V = 2)]
    (Γ₁ Γ₂ : Sphere P) (A B : P) (hAΓ₁ : A ∈ Γ₁) (hAΓ₂ : A ∈ Γ₂) (hBΓ₁ : B ∈ Γ₁) (hBΓ₂ : B ∈ Γ₂)
    (hAB : A ≠ B) (hObtuse : π / 2 < ∠ Γ₁.center A Γ₂.center) (hTriangle : AffineIndependent ℝ ![Γ₁.center, A, Γ₂.center]) :
    ∃ (C : P) (D : P) (E : P) (F : P),
      let T : Affine.Triangle ℝ P := ⟨![Γ₁.center, A, Γ₂.center], hTriangle⟩ in
      let Γcircum := T.circumsphere in
      C ∈ Γ₁ ∧ C ∈ Γcircum ∧ C ≠ A ∧
      D ∈ Γ₂ ∧ D ∈ Γcircum ∧ D ≠ A ∧
      E ∈ Γ₂ ∧ E ∈ line[ℝ, C, B] ∧ E ≠ B ∧
      F ∈ Γ₁ ∧ F ∈ line[ℝ, D, B] ∧ F ≠ B ∧
      Cospherical ({C, D, E, F} : Set P) := by
  sorry
