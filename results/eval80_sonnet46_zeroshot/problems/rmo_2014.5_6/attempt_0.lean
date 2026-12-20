import Mathlib

open EuclideanGeometry

noncomputable def triangleIncenter (P Q R : EuclideanSpace ℝ (Fin 2)) :
    EuclideanSpace ℝ (Fin 2) :=
  let a := dist Q R
  let b := dist P R
  let c := dist P Q
  (a / (a + b + c)) • P + (b / (a + b + c)) • Q + (c / (a + b + c)) • R

theorem rmo_2014_5_6
    (A B C : EuclideanSpace ℝ (Fin 2))
    (hABC : ¬Collinear ℝ ({A, B, C} : Set (EuclideanSpace ℝ (Fin 2))))
    (hA : angle B A C < Real.pi / 2)
    (hB : angle A B C < Real.pi / 2)
    (hC : angle A C B < Real.pi / 2)
    (D E F : EuclideanSpace ℝ (Fin 2))
    (hD : D ∈ segment ℝ B C)
    (hE : E ∈ segment ℝ C A)
    (hF : F ∈ segment ℝ A B)
    (hAE : dist A E = dist A F)
    (hBD : dist B D = dist B F)
    (hCD : dist C D = dist C E) :
    ∃ P : EuclideanSpace ℝ (Fin 2),
      P ∈ affineSpan ℝ ({triangleIncenter A F E, D} : Set (EuclideanSpace ℝ (Fin 2))) ∧
      P ∈ affineSpan ℝ ({triangleIncenter B D F, E} : Set (EuclideanSpace ℝ (Fin 2))) ∧
      P ∈ affineSpan ℝ ({triangleIncenter C E D, F} : Set (EuclideanSpace ℝ (Fin 2))) := by
  sorry
