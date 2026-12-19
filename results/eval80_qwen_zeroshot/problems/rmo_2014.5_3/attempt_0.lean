import Mathlib

open EuclideanGeometry

theorem rmo_2014_5_3 : ∀ (A B C : Point) (△ABC : Triangle A B C) (hAcute : △ABC.IsAcute) 
    (hLargestAngle : ∠B ≥ ∠A ∧ ∠B ≥ ∠C) (O : Point) (hO : O = △ABC.circumcenter)
    (X : Point) (hX : X ∈ (Line.mk B C).perpendicularBisector ∧ X ∈ Line.mk A C)
    (Y : Point) (hY : Y ∈ (Line.mk A B).perpendicularBisector ∧ Y ∈ Line.mk A C)
    (D : Point) (hD : D ∈ AngleBisector.internalBisector (∠A X B) ∧ D ∈ Line.mk A B)
    (E : Point) (hE : E ∈ AngleBisector.internalBisector (∠B Y C) ∧ E ∈ Line.mk B C),
    (Line.mk D E ∥ Line.mk A C) → (Line.mk B O ⊥ Line.mk A C) := by sorry
