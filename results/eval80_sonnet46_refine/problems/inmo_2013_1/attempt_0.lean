import Mathlib

noncomputable section
open Real EuclideanGeometry
open scoped Affine

variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MetricSpace P] [NormedAddTorsor V P]

theorem inmo_2013_1
    (Γ₁ Γ₂ : Sphere P)
    (hr₁ : 0 < Γ₁.radius) (hr₂ : 0 < Γ₂.radius)
    (R : P) (hR : Γ₁.IsExtTangentAt Γ₂ R)
    (pt_P : P) (hP_ne : Γ₁.center ≠ pt_P)
    (hl₁ : Γ₂.IsTangentAt pt_P line[ℝ, Γ₁.center, pt_P])
    (pt_Q : P) (hQ_ne : Γ₂.center ≠ pt_Q)
    (hl₂ : Γ₁.IsTangentAt pt_Q line[ℝ, Γ₂.center, pt_Q])
    (hnotpar : ¬ (line[ℝ, Γ₁.center, pt_P] ∥ line[ℝ, Γ₂.center, pt_Q]))
    (K : P) (hK₁ : K ∈ line[ℝ, Γ₁.center, pt_P]) (hK₂ : K ∈ line[ℝ, Γ₂.center, pt_Q])
    (hKPQ : dist K pt_P = dist K pt_Q) :
    dist pt_P pt_Q = dist pt_Q R ∧ dist pt_Q R = dist R pt_P := by
  sorry
