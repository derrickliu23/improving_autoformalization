import Mathlib

open EuclideanGeometry

theorem inmo_2014_1
    (A B C D : EuclideanSpace ℝ (Fin 2))
    (hD : D ∈ segment ℝ B C)
    (h_eq : dist A B + dist B D = dist A C + dist C D)
    (h_cycl : Concyclic ℝ ({B, C, Finset.centroid ℝ {A, B, D}, Finset.centroid ℝ {A, C, D}} : Set _))
    (h_tri : ¬ Collinear ℝ ({A, B, C} : Set _)) :
    dist A B = dist A C := by sorry
