import Mathlib

noncomputable section
open Real EuclideanGeometry
open scoped Affine

variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MetricSpace P] [NormedAddTorsor V P]

theorem inmo_2014_1 (A B C D : P) (hABC : ¬ Collinear ℝ ({A, B, C} : Set P))
    (hD : Sbtw ℝ B D C) (hABD_ACD : dist A B + dist B D = dist A C + dist C D)
    (h_cycle : Cospherical ({B, C,
        (AffineMap.lineMap B (midpoint ℝ A D) (2/3 : ℝ)),
        (AffineMap.lineMap C (midpoint ℝ A D) (2/3 : ℝ))} : Set P)) :
    dist A B = dist A C := by
  sorry
