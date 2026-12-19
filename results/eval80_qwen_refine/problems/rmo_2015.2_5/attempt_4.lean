import Mathlib

noncomputable section
open Real EuclideanGeometry
open scoped Affine

variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MetricSpace P] [NormedAddTorsor V P]

/-- Two circles Gamma and Sigma intersect at A and B, center of Sigma lies on Gamma.
  C on Gamma, D on Sigma, with C, B, D collinear. E on Sigma with DE parallel to AC. Show AE = AB. -/
theorem rmo_2015_2_5 (Gamma Sigma : Sphere P) (A B C D E : P)
    (hAB : A ≠ B)
    (hABG : A ∈ Gamma) (hABS : A ∈ Sigma)
    (hBBG : B ∈ Gamma) (hBBS : B ∈ Sigma)
    (hOonG : Sigma.center ∈ Gamma)
    (hC : C ∈ Gamma) (hD : D ∈ Sigma) (hE : E ∈ Sigma)
    (hCBD : Collinear ℝ {C, B, D})
    (hDEAC : line[ℝ, D, E] ∥ line[ℝ, A, C]) :
    dist A E = dist A B := by
  sorry
