import Mathlib

noncomputable section
open Real EuclideanGeometry
open scoped Affine

variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MetricSpace P] [NormedAddTorsor V P]

theorem inmo_2013_1 (Γ₁ Γ₂ : Sphere P) (O₁ O₂ R P₁ Q₁ K : P)
    (hO₁_center : O₁ = Γ₁.center)
    (hO₂_center : O₂ = Γ₂.center)
    (hR : Γ₁.IsExtTangentAt Γ₂ R)
    (hP₁ : Γ₂.IsTangentAt P₁ (line[ℝ, K, P₁]))
    (hQ₁ : Γ₂.IsTangentAt Q₁ (line[ℝ, K, Q₁]))
    (hKP₁ : K ≠ P₁)
    (hKQ₁ : K ≠ Q₁)
    (hO₁_on_l1 : O₁ ∈ line[ℝ, K, P₁])
    (hO₂_on_l2 : O₂ ∈ line[ℝ, K, Q₁])
    (hNotParallel : ¬ line[ℝ, K, P₁] ∥ line[ℝ, K, Q₁])
    (hKP_eq_KQ : dist K P₁ = dist K Q₁) :
    dist P₁ Q₁ = dist Q₁ R ∧ dist Q₁ R = dist R P₁ := by
  sorry
