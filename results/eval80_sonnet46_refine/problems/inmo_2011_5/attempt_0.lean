import Mathlib

noncomputable section
open Real EuclideanGeometry
open scoped Affine

variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MetricSpace P] [NormedAddTorsor V P]

theorem inmo_2011_5
    [Fact (Module.finrank ℝ V = 2)]
    (A B C D E F G H : P) (Γ : Sphere P)
    (hA : A ∈ Γ) (hB : B ∈ Γ) (hC : C ∈ Γ) (hD : D ∈ Γ)
    -- ABCD is a convex cyclic quadrilateral (diagonals separate opposite vertices)
    (hBD : (line[ℝ, A, C]).SOppSide B D)
    (hAC : (line[ℝ, B, D]).SOppSide A C)
    -- E is the midpoint of arc AB not containing C
    (hE : E ∈ Γ) (hEeq : dist E A = dist E B) (hEopp : (line[ℝ, A, B]).SOppSide E C)
    -- F is the midpoint of arc BC not containing A
    (hF : F ∈ Γ) (hFeq : dist F B = dist F C) (hFopp : (line[ℝ, B, C]).SOppSide F A)
    -- G is the midpoint of arc CD not containing A
    (hG : G ∈ Γ) (hGeq : dist G C = dist G D) (hGopp : (line[ℝ, C, D]).SOppSide G A)
    -- H is the midpoint of arc DA not containing B
    (hH : H ∈ Γ) (hHeq : dist H D = dist H A) (hHopp : (line[ℝ, D, A]).SOppSide H B)
    -- The product condition AC · BD = EG · FH
    (hprod : dist A C * dist B D = dist E G * dist F H) :
    -- The four lines AC, BD, EG, FH are concurrent
    ∃ X : P, X ∈ line[ℝ, A, C] ∧ X ∈ line[ℝ, B, D] ∧ X ∈ line[ℝ, E, G] ∧ X ∈ line[ℝ, F, H] := by
  sorry
