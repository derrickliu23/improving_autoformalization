import Mathlib
open EuclideanGeometry

theorem rmo_2014_4_5
    {P : Type*} [MetricSpace P] [EuclideanPlane P]
    (A B C : P)
    (hABC_nondeg : (Triangle.mk A B C).Nondegenerate)
    (h_acute : angle B A C < Real.pi / 2 ∧ angle A B C < Real.pi / 2 ∧ angle A C B < Real.pi / 2)
    (I : P := (Triangle.mk A B C).incenter)
    (D : P := (Triangle.mk A B C).incircle_tangentPoint 0)
    (tABD : Triangle P := Triangle.mk A B D)
    (hABD_nondeg : tABD.Nondegenerate)
    (tACD : Triangle P := Triangle.mk A C D)
    (hACD_nondeg : tACD.Nondegenerate)
    (E : P := tABD.incircle_tangentPoint 2)
    (F : P := tACD.incircle_tangentPoint 0)
    : Concyclic P {B, E, I, F} := by sorry
