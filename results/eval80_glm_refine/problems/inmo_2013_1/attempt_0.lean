import Mathlib

noncomputable section
open Real EuclideanGeometry
open scoped Affine

variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MetricSpace P] [NormedAddTorsor V P]

theorem inmo_2013_1
    [Fact (Module.finrank ℝ V = 2)]
    (Γ₁ Γ₂ : Sphere P) (R : P) (hext : Γ₁.IsExtTangentAt Γ₂ R)
    (hr₁ : 0 < Γ₁.radius) (hr₂ : 0 < Γ₂.radius)
    (l₁ l₂ : AffineSubspace ℝ P) (A B : P)
    (htan₁ : Γ₂.IsTangentAt A l₁) (hO₁ : Γ₁.center ∈ l₁)
    (htan₂ : Γ₁.IsTangentAt B l₂) (hO₂ : Γ₂.center ∈ l₂)
    (K : P) (hK₁ : K ∈ l₁) (hK₂ : K ∈ l₂) (hnpar : ¬ l₁ ∥ l₂)
    (heq : dist K A = dist K B) :
    dist A B = dist B R ∧ dist B R = dist R A := by
  sorry
