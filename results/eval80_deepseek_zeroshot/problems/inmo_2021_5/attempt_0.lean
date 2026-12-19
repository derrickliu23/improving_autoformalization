import Mathlib

open Real
open EuclideanGeometry
open scoped EuclideanGeometry

variable (A B C D E : EuclideanPlane)

theorem inmo_2021_5 (hconv : ConvexIndependent ℝ ![A, B, C, D])
  (h1 : ∠ A B D = π / 6)
  (h2 : ∠ B C A = 5 * π / 12)
  (h3 : ∠ A C D = 5 * π / 36)
  (h4 : dist C D = dist C B)
  (h5 : B ∈ openSegment ℝ C E)
  (h6 : E ∈ (Triangle.mk D A C).circumsphere) : dist C E = dist B D := by sorry
