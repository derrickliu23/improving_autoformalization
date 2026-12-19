import Mathlib.Geometry.Euclidean.Basic
import Mathlib.Geometry.Euclidean.Triangle

open EuclideanGeometry
open AffineSubspace
open Set

variable {P V : Type _} [MetricSpace P] [NormedAddTorsor V P] [InnerProductSpace ℝ V] [FiniteDimensional ℝ V]

theorem rmo_2014_4_5 (A B C I D E F : P)
    (hT : AffineIndependent ℝ ![A, B, C])
    (hAcute1 : ∠ A B C < π / 2)
    (hAcute2 : ∠ B C A < π / 2)
    (hAcute3 : ∠ C A B < π / 2)
    (hI : I = (Triangle.mk A B C).incenter)
    (hD : D = orthogonalProjection (span ℝ {B, C}) I)
    (hDseg : D ∈ segment ℝ B C)
    (hDdist : dist I D = (Triangle.mk A B C).inradius)
    (hT1 : AffineIndependent ℝ ![A, B, D])
    (hE : E = orthogonalProjection (span ℝ {A, B}) (Triangle.mk A B D).incenter)
    (hEseg : E ∈ segment ℝ A B)
    (hEdist : dist (Triangle.mk A B D).incenter E = (Triangle.mk A B D).inradius)
    (hT2 : AffineIndependent ℝ ![A, C, D])
    (hF : F = orthogonalProjection (span ℝ {C, D}) (Triangle.mk A C D).incenter)
    (hFseg : F ∈ segment ℝ C D)
    (hFdist : dist (Triangle.mk A C D).incenter F = (Triangle.mk A C D).inradius) :
    Cocyclic B E I F := by
  sorry
