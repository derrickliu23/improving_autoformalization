import Mathlib
open EuclideanGeometry

theorem rmo_2016_1_5 (A B C : EuclideanSpace ℝ (Fin 2)) 
    (hABC : ¬ Collinear ℝ ({A, B, C} : Set _))
    (let G := (A + B + C) / 3)
    (X Y : EuclideanSpace ℝ (Fin 2))
    (hXon : Collinear ℝ ({X, B, C} : Set _))
    (hXneB : X ≠ B) (hXneC : X ≠ C)
    (hYon : Collinear ℝ ({Y, B, C} : Set _))
    (hYneB : Y ≠ B) (hYneC : Y ≠ C)
    (hXcirc : ∃ (c : Sphere _), A ∈ c ∧ G ∈ c ∧ B ∈ c ∧ X ∈ c)
    (hYcirc : ∃ (c : Sphere _), A ∈ c ∧ G ∈ c ∧ C ∈ c ∧ Y ∈ c) :
    (A + X + Y) / 3 = G := by sorry
