import Mathlib.Geometry.Euclidean.Basic
open EuclideanGeometry
open Real
open AffineSubspace

theorem rmo_2014_5_6 {P V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [MetricSpace P]
    [NormedAddTorsor V P] [FiniteDimensional ℝ V] (hd : finrank ℝ V = 2) (tr : Triangle ℝ P)
    (h_acute : ∀ i : Fin 3, tr.angle i < π/2) :
    let I := tr.incenter
    let D := orthogonalProjection (affineSpan ℝ {tr.point₁, tr.point₂}) I
    let E := orthogonalProjection (affineSpan ℝ {tr.point₂, tr.point₀}) I
    let F := orthogonalProjection (affineSpan ℝ {tr.point₀, tr.point₁}) I
    let trAFE : Triangle ℝ P := ⟨tr.point₀, F, E⟩
    let trBDF : Triangle ℝ P := ⟨tr.point₁, D, F⟩
    let trCED : Triangle ℝ P := ⟨tr.point₂, E, D⟩
    let I₁ := trAFE.incenter
    let I₂ := trBDF.incenter
    let I₃ := trCED.incenter in
    ∃ p : P, p ∈ affineSpan ℝ {I₁, D} ∧ p ∈ affineSpan ℝ {I₂, E} ∧ p ∈ affineSpan ℝ {I₃, F} := by
  sorry
