import Mathlib

noncomputable section
open Real EuclideanGeometry
open scoped Affine

variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MetricSpace P] [NormedAddTorsor V P]

theorem inmo_2013_1 (Γ₁ Γ₂ : Sphere P) (O₁ O₂ R P Q K : P)
    (hRO₁ : O₁ = Γ₁.center)
    (hRO₂ : O₂ = Γ₂.center)
    (hR : Γ₁.IsExtTangentAt Γ₂ R)
    (hP : Γ₂.IsTangentAt P (line[ℝ, K, P]))
    (hQ : Γ₂.IsTangentAt Q (line[ℝ, K, Q]))
    (hKP : K ≠ P)
    (hKQ : K ≠ Q)
    (hO₁ : O₁ ∈ line[ℝ, K, P])
    (hO₂ : O₂ ∈ line[ℝ, K, Q])
    (hNotParallel : ¬ line[ℝ, K, P] ∥ line[ℝ, K, Q])
    (hKP_KQ : dist K P = dist K Q) :
    dist P Q = dist Q R ∧ dist Q R = dist R P := by
  sorry
