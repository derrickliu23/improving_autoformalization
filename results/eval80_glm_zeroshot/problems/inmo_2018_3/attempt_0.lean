import Mathlib

open EuclideanGeometry
open scoped Matrix

abbrev P := EuclideanSpace ℝ (Fin 2)

def Γ1 (O1 A : P) : Set P := Metric.sphere O1 (dist O1 A)
def Γ2 (O2 A : P) : Set P := Metric.sphere O2 (dist O2 A)

theorem inmo_2018_3 (O1 O2 A B C D E F : P)
    (hBΓ1 : B ∈ Γ1 O1 A)
    (hBΓ2 : B ∈ Γ2 O2 A)
    (hAB : A ≠ B)
    (hObtuse : Angle O1 A O2 > π / 2)
    (hNonCollinear : ¬ Collinear ℝ {O1, A, O2})
    (hC : C ∈ Γ1 O1 A ∧ C ∈ circumsphere ![O1, A, O2] ∧ C ≠ A)
    (hD : D ∈ Γ2 O2 A ∧ D ∈ circumsphere ![O1, A, O2] ∧ D ≠ A)
    (hE : E ∈ affineSpan ℝ {B, C} ∧ E ∈ Γ2 O2 A ∧ E ≠ B)
    (hF : F ∈ affineSpan ℝ {B, D} ∧ F ∈ Γ1 O1 A ∧ F ≠ B)
    (hCB : C ≠ B) (hDB : D ≠ B) :
    Concyclic {C, D, E, F} :=
  by sorry
