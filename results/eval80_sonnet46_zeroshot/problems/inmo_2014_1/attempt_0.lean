import Mathlib

open EuclideanGeometry

theorem inmo_2014_1 (A B C D : EuclideanSpace ℝ (Fin 2))
    (hABC : AffineIndependent ℝ ![A, B, C])
    (hD : D ∈ Set.segment ℝ B C)
    (hcond : dist A B + dist B D = dist A C + dist C D)
    (hconcyclic : Cospherical ({B, C, (1 / 3 : ℝ) • (A + B + D), (1 / 3 : ℝ) • (A + C + D)} :
                                Set (EuclideanSpace ℝ (Fin 2)))) :
    dist A B = dist A C := by sorry
