import Mathlib

noncomputable section
open Real EuclideanGeometry
open scoped Affine

variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MetricSpace P] [NormedAddTorsor V P]

theorem inmo_2014_1 (A B C D : P)
    (hABC : AffineIndependent ℝ ![A, B, C])
    (hD : Sbtw ℝ B D C)
    (hcond : dist A B + dist B D = dist A C + dist C D)
    (G₁ G₂ : P)
    (hG₁ : G₁ = Finset.univ.centroid ℝ ![A, B, D])
    (hG₂ : G₂ = Finset.univ.centroid ℝ ![A, C, D])
    (hcyc : Concyclic ({B, C, G₁, G₂} : Set P)) :
    dist A B = dist A C := by
  sorry
