import Mathlib

noncomputable section
open Real EuclideanGeometry
open scoped Affine

variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MetricSpace P] [NormedAddTorsor V P]

/-- Two circles Gamma and Sigma intersect at A and B, center of Sigma lies on Gamma.
  C on Gamma, D on Sigma, with C, B, D collinear. E on Sigma with DE parallel to AC. Show AE = AB. -/
theorem rmo_2015_2_5 (Γ Sigma : Sphere P) (A B C D E : P)
    (hAB : A ≠ B)
    (hABΓ : A ∈ Γ) (hABΣ : A ∈ Sigma) (hBBΓ : B ∈ Γ) (hBBΣ : B ∈ Sigma)
    (hOonΓ : Sigma.center ∈ Γ)
    (hC : C ∈ Γ) (hD : D ∈ Sigma) (hE : E ∈ Sigma)
    (hCBD : Collinear ℝ {C, B, D})
    (hDEAC : line[ℝ, D, E] ∥ line[ℝ, A, C]) :
    dist A E = dist A B := by
  sorry
