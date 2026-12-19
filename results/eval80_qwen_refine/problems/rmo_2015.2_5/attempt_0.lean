import Mathlib

noncomputable section
open Real EuclideanGeometry
open scoped Affine

variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MetricSpace P] [NormedAddTorsor V P]

/-- Two circles Γ and Σ intersect at A and B, center of Σ lies on Γ.
  C on Γ, D on Σ, with C,B,D collinear. E on Σ with DE ∥ AC. Show AE = AB. -/
theorem rmo_2015_2_5 (Γ Σ : Sphere P) (A B C D E : P)
    (hΓ : Center Γ) (hΣ : Center Σ) (AB : A ≠ B)
    (hABΓ : A ∈ Γ) (hABΣ : A ∈ Σ) (hBBΓ : B ∈ Γ) (hBBΣ : B ∈ Σ)
    (hOonΓ : Σ.center ∈ Γ)
    (hC : C ∈ Γ) (hD : D ∈ Σ) (hE : E ∈ Σ)
    (hCBD : Collinear ℝ {C, B, D})
    (hDEAC : line[ℝ, D, E] ∥ line[ℝ, A, C]) :
    dist A E = dist A B := by
  sorry
