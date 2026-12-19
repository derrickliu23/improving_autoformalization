import Mathlib.Geometry.Euclidean.Triangle
import Mathlib.Geometry.Euclidean.Basic
import Mathlib.Geometry.Euclidean.Between
import Mathlib.LinearAlgebra.AffineSpace.AffineSubspace
open EuclideanGeometry
open Real
open scoped Real
open scoped EuclideanGeometry

variable {P : Type*} [NormedAddCommGroup P] [InnerProductSpace ℝ P] [MetricSpace P] [FiniteDimensional ℝ P]

theorem rmo_2014_5_3 (A B C : P) (hIndep : AffineIndependent ℝ ![A, B, C])
    (hAcute1 : ∠ A B C < π / 2) (hAcute2 : ∠ B C A < π / 2) (hAcute3 : ∠ C A B < π / 2)
    (hLargest1 : ∠ A B C ≥ ∠ B C A) (hLargest2 : ∠ A B C ≥ ∠ C A B)
    (X : P) (hX : Collinear ℝ ({A, C, X} : Set P) ∧ dist X B = dist X C)
    (Y : P) (hY : Collinear ℝ ({A, C, Y} : Set P) ∧ dist Y A = dist Y B)
    (D : P) (hD : Collinear ℝ ({A, B, D} : Set P) ∧ ∠ A X D = ∠ D X B ∧ Wbtw ℝ A D B)
    (E : P) (hE : Collinear ℝ ({B, C, E} : Set P) ∧ ∠ B Y E = ∠ E Y C ∧ Wbtw ℝ B E C) :
    let tr : Triangle ℝ P := ⟨A, B, C, hIndep⟩
    let O := tr.circumcenter
    in (AffineSubspace.Parallel (affineSpan ℝ {D, E}) (affineSpan ℝ {A, C})) → ((B - O) ⟂ (A - C)) := by
  sorry
