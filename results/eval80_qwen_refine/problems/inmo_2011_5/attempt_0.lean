import Mathlib

noncomputable section
open Real EuclideanGeometry
open scoped Affine

variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MetricSpace P] [NormedAddTorsor V P]

theorem inmo_2011_5 (A B C D : P) (Γ : Sphere P) (E F G H : P)
    (h_quad_inscribed : A ∈ Γ ∧ B ∈ Γ ∧ C ∈ Γ ∧ D ∈ Γ)
    (h_mid_arc_AB : E = Γ.midpointArc A B) (h_mid_arc_BC : F = Γ.midpointArc B C)
    (h_mid_arc_CD : G = Γ.midpointArc C D) (h_mid_arc_DA : H = Γ.midpointArc D A)
    (h_product : dist A C * dist B D = dist E G * dist F H) :
    ∃ X : P, X ∈ line[ℝ, A, C] ∧ X ∈ line[ℝ, B, D] ∧ X ∈ line[ℝ, E, G] ∧ X ∈ line[ℝ, F, H] := by
  sorry
