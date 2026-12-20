import Mathlib

noncomputable section
open Real EuclideanGeometry
open scoped Affine

variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MetricSpace P] [NormedAddTorsor V P]

theorem rmo_2013_1_5 (A B C D E : P)
    (hABC : AffineIndependent ℝ ![A, B, C])
    (hA : ∠ B A C = π / 2)
    (hAB : dist A B = dist A C)
    (hD : D = AffineMap.lineMap B C (1 / 4 : ℝ))
    (hE : E = AffineMap.lineMap B C (2 / 3 : ℝ)) :
    ∠ D A E = π / 4 := by
  sorry
