import Mathlib

noncomputable section
open Real EuclideanGeometry

variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MetricSpace P] [NormedAddTorsor V P]

theorem rmo_2013_1_5 (A B C D E : P)
    (hABC : ¬ Collinear ℝ ({A, B, C} : Set P))
    (hA : ∠ B A C = π / 2)
    (hAB : dist A B = dist A C)
    (hD : D = AffineMap.lineMap B C ((1 : ℝ)/4))
    (hE : E = AffineMap.lineMap B C ((2 : ℝ)/3)) :
    ∠ D A E = π / 4 := by
  sorry
