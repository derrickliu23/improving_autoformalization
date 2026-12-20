import Mathlib

noncomputable section
open Real EuclideanGeometry
open scoped Affine

variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MetricSpace P] [NormedAddTorsor V P]

theorem inmo_2000_4 (A B C D : P)
    (hconv : (line[ℝ, A, B]).SSameSide C D ∧ (line[ℝ, B, C]).SSameSide D A ∧
             (line[ℝ, C, D]).SSameSide A B ∧ (line[ℝ, D, A]).SSameSide B C)
    (h1 : dist A B = dist C D)
    (h2 : (Real.sqrt 3 + 1) * dist B C = dist D A)
    (h3 : ∠ C D A - ∠ D A B = π / 6) :
    ∠ A B C - ∠ B C D = π / 2 := by
  sorry
