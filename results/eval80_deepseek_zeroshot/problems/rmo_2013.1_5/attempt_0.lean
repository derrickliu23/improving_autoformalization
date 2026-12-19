import Mathlib
open EuclideanGeometry

theorem rmo_2013_1_5 {P : Type*} [EuclideanPlane P] (A B C : P) (hA : ∠ B A C = π / 2) (hAB : dist A B = dist A C) :
    let D : P := (3/4 : ℝ) • B + (1/4 : ℝ) • C
    let E : P := (1/3 : ℝ) • B + (2/3 : ℝ) • C
    in ∠ D A E = π / 4 := by
  sorry
