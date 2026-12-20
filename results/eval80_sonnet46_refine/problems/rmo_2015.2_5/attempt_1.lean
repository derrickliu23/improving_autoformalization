import Mathlib

noncomputable section
open Real EuclideanGeometry
open scoped Affine

variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MetricSpace P] [NormedAddTorsor V P]

theorem rmo_2015_2_5
    (Γ Ω : Sphere P)
    (A B C D E : P)
    (hAΓ : A ∈ Γ) (hAΩ : A ∈ Ω)
    (hBΓ : B ∈ Γ) (hBΩ : B ∈ Ω)
    (hAB : A ≠ B)
    (hcenter : Ω.center ∈ Γ)
    (hCΓ : C ∈ Γ)
    (hDΩ : D ∈ Ω)
    (hCBD : Collinear ℝ ({C, B, D} : Set P))
    (hEΩ : E ∈ Ω)
    (hAC : A ≠ C)
    (hDE : D ≠ E)
    (hpar : line[ℝ, D, E] ∥ line[ℝ, A, C]) :
    dist A E = dist A B := by
  sorry
