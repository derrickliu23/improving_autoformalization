import Mathlib

noncomputable section
open Real EuclideanGeometry
open scoped Affine

variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MetricSpace P] [NormedAddTorsor V P]

theorem rmo_2013_1_5 (A B C D E : P) (hA : ∠ B A C = π / 2) (hABAC : dist A B = dist A C)
    (hD : D ∈ line[ℝ, B, C]) (hE : E ∈ line[ℝ, B, C])
    (hratio : dist B D / dist D E = 3 / 5 ∧ dist D E / dist E C = 5 / 4) :
    ∠ D A E = π / 4 := by
  sorry
