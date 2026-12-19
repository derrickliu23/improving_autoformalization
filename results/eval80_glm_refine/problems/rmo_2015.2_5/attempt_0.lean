import Mathlib

noncomputable section
open Real EuclideanGeometry
open scoped Affine

variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MetricSpace P] [NormedAddTorsor V P]

theorem rmo_2015_2_5 [Fact (Module.finrank ℝ V = 2)]
    (Γ Σ' : Sphere P) (A B C D E : P)
    (hA : A ∈ Γ) (hB : B ∈ Γ) (hA' : A ∈ Σ') (hB' : B ∈ Σ')
    (hO : Σ'.center ∈ Γ)
    (hC : C ∈ Γ) (hD : D ∈ Σ')
    (hcoll : Collinear ℝ ({C, B, D} : Set P))
    (hE : E ∈ Σ')
    (hpar : line[ℝ, D, E] ∥ line[ℝ, A, C])
    (hneAB : A ≠ B) (hneAC : A ≠ C) (hneCB : C ≠ B) (hneDB : D ≠ B) :
    dist A E = dist A B := by
  sorry
