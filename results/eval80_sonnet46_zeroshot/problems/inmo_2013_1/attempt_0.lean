import Mathlib

theorem inmo_2013_1
    (O₁ O₂ R P Q K : EuclideanSpace ℝ (Fin 2)) (r₁ r₂ : ℝ)
    (hr₁ : 0 < r₁) (hr₂ : 0 < r₂)
    (hext : dist O₁ O₂ = r₁ + r₂)
    (hR₁ : dist O₁ R = r₁)
    (hR₂ : dist O₂ R = r₂)
    (hP : dist O₂ P = r₂)
    (htan₁ : ⟪P - O₂, P - O₁⟫_ℝ = 0)
    (hQ : dist O₁ Q = r₁)
    (htan₂ : ⟪Q - O₁, Q - O₂⟫_ℝ = 0)
    (hK₁ : ∃ t : ℝ, K = O₁ + t • (P - O₁))
    (hK₂ : ∃ s : ℝ, K = O₂ + s • (Q - O₂))
    (hnotpar : ¬∃ c : ℝ, P - O₁ = c • (Q - O₂))
    (hKPQ : dist K P = dist K Q) :
    dist P Q = dist Q R ∧ dist Q R = dist R P := by sorry
