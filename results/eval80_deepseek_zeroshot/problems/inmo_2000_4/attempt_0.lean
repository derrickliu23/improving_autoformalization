import Mathlib.Geometry.Euclidean.Polygon
open Real
open Polygon
open EuclideanGeometry

theorem inmo_2000_4 (poly : Polygon 4 (EuclideanSpace ℝ (Fin 2))) (h_conv : poly.Convex) :
    let P := poly.points 0
    let Q := poly.points 1
    let R := poly.points 2
    let S := poly.points 3
    in (dist P Q = dist R S) ∧
       ((Real.sqrt 3 + 1) * dist Q R = dist S P) ∧
       (∠ R S P - ∠ S P Q = π / 6) →
       (∠ P Q R - ∠ Q R S = π / 2) := by
  sorry
