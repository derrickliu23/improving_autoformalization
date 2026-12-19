import Mathlib.Geometry.Euclidean.Plane
open scoped EuclideanGeometry

variable {P : Type*} [EuclideanPlane P]

theorem inmo_2018_3 (O1 O2 A B C D E F : P)
    (hO1O2 : O1 ≠ O2) (hAB : A ≠ B)
    (hB1 : dist B O1 = dist A O1) (hB2 : dist B O2 = dist A O2)
    (hAngle : ∠ O1 A O2 > π / 2)
    (hC_Γ1 : dist C O1 = dist A O1) (hD_Γ2 : dist D O2 = dist A O2)
    (hC_circum : Concyclic {O1, A, O2, C}) (hD_circum : Concyclic {O1, A, O2, D})
    (hCA : C ≠ A) (hDA : D ≠ A)
    (hE_Γ2 : dist E O2 = dist A O2) (hF_Γ1 : dist F O1 = dist A O1)
    (hE_line : Collinear ℝ {C, B, E}) (hF_line : Collinear ℝ {D, B, F})
    (hEB : E ≠ B) (hFB : F ≠ B) :
    Concyclic {C, D, E, F} := by
  sorry
