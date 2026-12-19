import Mathlib.Geometry.Euclidean.Basic
import Mathlib.Geometry.Euclidean.Angle
import Mathlib.Geometry.Euclidean.Reflection
import Mathlib.Geometry.Euclidean.Collinear
import Mathlib.Geometry.Euclidean.Between
open EuclideanGeometry
open Real
open Set

abbrev Plane : Type _ := EuclideanSpace ℝ (Fin 2)

theorem rmo_2010_5 (A B C E F M : Plane)
    (h_triangle : ¬Collinear ℝ ({A, B, C} : Set Plane))
    (hA : ∠ B A C = π/3)
    (hE_bisector : ∠ A B E = ∠ E B C)
    (hF_bisector : ∠ A C F = ∠ F C B)
    (hE_on_side : Sbtw ℝ A E C)
    (hF_on_side : Sbtw ℝ A F B)
    (hEF : E ≠ F)
    (hM_reflection : M = reflection (affineSpan ℝ {E, F}) A) :
    Collinear ℝ ({B, C, M} : Set Plane) := by
  sorry
