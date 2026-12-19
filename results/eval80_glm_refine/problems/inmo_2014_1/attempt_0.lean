import Mathlib

noncomputable section
open Real EuclideanGeometry
open scoped Affine

variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MetricSpace P] [NormedAddTorsor V P]

theorem inmo_2014_1 (A B C D : P)
    (hABC : AffineIndependent ℝ ![A, B, C])
    (hD : Sbtw ℝ B D C)
    (hsum : dist A B + dist B D = dist A C + dist C D)
    (hcyc : Cospherical ({B, C, Finset.univ.centroid ℝ ![A, B, D], Finset.univ.centroid ℝ ![A, C, D]} : Set P)) :
    dist A B = dist A C := by
  sorry
