import Mathlib

noncomputable section
open Real EuclideanGeometry
open scoped Affine

variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MetricSpace P] [NormedAddTorsor V P]

def ConvexQuadrilateral (A B C D : P) : Prop :=
  (line[ℝ, A, B]).SSameSide C D ∧ (line[ℝ, B, C]).SSameSide D A ∧
  (line[ℝ, C, D]).SSameSide A B ∧ (line[ℝ, D, A]).SSameSide B C

theorem inmo_2021_5 (A B C D E : P)
  (h_conv : ConvexQuadrilateral A B C D)
  (h_angle1 : ∠ A B D = π / 6)
  (h_angle2 : ∠ B C A = 5 * π / 12)
  (h_angle3 : ∠ A C D = 5 * π / 36)
  (h_dist : dist C D = dist C B)
  (h_triangle : AffineIndependent ℝ ![D, A, C])
  (hE_circle : E ∈ (⟨![D, A, C], h_triangle⟩ : Affine.Triangle ℝ P).circumsphere)
  (h_between : Sbtw ℝ C B E) :
  dist C E = dist B D := by
  sorry
