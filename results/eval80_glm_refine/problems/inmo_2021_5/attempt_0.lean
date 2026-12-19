import Mathlib

noncomputable section
open Real EuclideanGeometry
open scoped Affine

variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MetricSpace P] [NormedAddTorsor V P]

/-- Definition of a convex quadrilateral ABCD: each side-line has the other two vertices on the same side. -/
def ConvexQuad (A B C D : P) : Prop :=
  (line[ℝ, A, B]).SSameSide C D ∧ (line[ℝ, B, C]).SSameSide D A ∧
  (line[ℝ, C, D]).SSameSide A B ∧ (line[ℝ, D, A]).SSameSide B C

theorem inmo_2021_5 (A B C D E : P)
    (h_conv : ConvexQuad A B C D)
    (h1 : ∠ A B D = π / 6)
    (h2 : ∠ B C A = 5 * π / 12)
    (h3 : ∠ A C D = 5 * π / 36)
    (h4 : dist C D = dist C B)
    (h5 : Sbtw ℝ C B E) -- E lies on the extension of CB
    (h6 : Cospherical ({D, A, C, E} : Set P)) : -- E lies on circumcircle of DAC
    dist C E = dist B D := by
  sorry
