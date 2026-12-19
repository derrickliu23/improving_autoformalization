import Mathlib

noncomputable section
open Real EuclideanGeometry
open scoped Affine

variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MetricSpace P] [NormedAddTorsor V P]

theorem inmo_2014_1 (A B C D : P)
    (hD : D ∈ segment ℝ B C)
    (hABBD : dist A B + dist B D = dist A C + dist C D)
    (hCentroidsCyclic : Cospherical ({B, C,
      Finset.univ.centroid ℝ (AffineMap.lineMap A D ∘ ![0, 1, 0]),
      Finset.univ.centroid ℝ (AffineMap.lineMap A D ∘ ![0, 0, 1])} : Set P)) :
    dist A B = dist A C := by
  sorry
