import Mathlib

noncomputable section
open Real EuclideanGeometry
open scoped Affine

variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MetricSpace P] [NormedAddTorsor V P]

theorem rmo_2015_2_5
    (Γ Σ' : Sphere P)
    (A B C D E : P)
    (hAΓ : A ∈ Γ) (hAΣ : A ∈ Σ')
    (hBΓ : B ∈ Γ) (hBΣ : B ∈ Σ')
    (hAB : A ≠ B)
    (hcenter : Σ'.center ∈ Γ)
    (hCΓ : C ∈ Γ)
    (hDΣ : D ∈ Σ')
    (hCBD : Collinear ℝ ({C, B, D} : Set P))
    (hEΣ : E ∈ Σ')
    (hAC : A ≠ C)
    (hDE : D ≠ E)
    (hpar : line[ℝ, D, E] ∥ line[ℝ, A, C]) :
    dist A E = dist A B := by
  sorry
