import Mathlib

open EuclideanGeometry Real

theorem rmo_2013_1_5 (A B C : EuclideanSpace ℝ (Fin 2))
    (hAB : dist A B = dist A C)
    (hangle : angle B A C = π / 2)
    (hBC : B ≠ C) :
    let D := B + (1 / 4 : ℝ) • (C - B)
    let E := B + (2 / 3 : ℝ) • (C - B)
    angle D A E = π / 4 := by sorry
