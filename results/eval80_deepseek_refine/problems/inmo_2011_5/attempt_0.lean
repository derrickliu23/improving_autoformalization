import Mathlib

noncomputable section
open Real EuclideanGeometry
open scoped Affine

variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MetricSpace P] [NormedAddTorsor V P]

/-- A convex quadrilateral: for each side, the other two vertices lie strictly on the same side. -/
def ConvexQuad (A B C D : P) : Prop :=
  (line[ℝ, A, B]).SSameSide C D ∧ (line[ℝ, B, C]).SSameSide D A ∧
  (line[ℝ, C, D]).SSameSide A B ∧ (line[ℝ, D, A]).SSameSide B C

theorem inmo_2011_5 (A B C D E F G H : P) (Γ : Sphere P)
    (hA : A ∈ Γ) (hB : B ∈ Γ) (hC : C ∈ Γ) (hD : D ∈ Γ)
    (h_conv : ConvexQuad A B C D)
    (hE : E ∈ Γ) (hE_arc : dist A E = dist E B) (hE_side : (line[ℝ, A, B]).SSameSide E C)
    (hF : F ∈ Γ) (hF_arc : dist B F = dist F C) (hF_side : (line[ℝ, B, C]).SSameSide F A)
    (hG : G ∈ Γ) (hG_arc : dist C G = dist G D) (hG_side : (line[ℝ, C, D]).SSameSide G B)
    (hH : H ∈ Γ) (hH_arc : dist D H = dist H A) (hH_side : (line[ℝ, D, A]).SSameSide H C)
    (hprod : dist A C * dist B D = dist E G * dist F H) :
    ∃ X : P, X ∈ line[ℝ, A, C] ∧ X ∈ line[ℝ, B, D] ∧ X ∈ line[ℝ, E, G] ∧ X ∈ line[ℝ, F, H] := by
  sorry
