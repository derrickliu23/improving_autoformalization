import Mathlib.Geometry.Euclidean.Triangle
import Mathlib.Geometry.Euclidean.Between

open Affine
open EuclideanGeometry

theorem inmo_2014_1 (P : Type*) [MetricSpace P] [NormedAddTorsor V P] [InnerProductSpace ℝ V] [FiniteDimensional ℝ V]
    (A B C D : P) (h_triangle : AffineIndependent ℝ ![A, B, C]) (hD : Wbtw B D C)
    (h_dist : dist A B + dist B D = dist A C + dist C D)
    (h_concyclic : ∃ (O : P) (r : ℝ), r ≥ 0 ∧ dist O B = r ∧ dist O C = r ∧
        dist O (⟨A, B, D⟩.centroid) = r ∧ dist O (⟨A, C, D⟩.centroid) = r) :
    dist A B = dist A C := by
  sorry
