import Mathlib

noncomputable section
open Real EuclideanGeometry
open scoped Affine

variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MetricSpace P] [NormedAddTorsor V P]

theorem rmo_2014_4_5 (T_ABC : Affine.Triangle ℝ P) (h_acute : T_ABC.AcuteAngled)
    (hABD : AffineIndependent ℝ ![T_ABC.points 0, T_ABC.points 1, T_ABC.touchpoint ∅ 0])
    (hACD : AffineIndependent ℝ ![T_ABC.points 0, T_ABC.points 2, T_ABC.touchpoint ∅ 0]) :
    let A := T_ABC.points 0
    let B := T_ABC.points 1
    let C := T_ABC.points 2
    let I := T_ABC.incenter
    let D := T_ABC.touchpoint ∅ 0
    let T_ABD : Affine.Triangle ℝ P := ⟨![A, B, D], hABD⟩
    let T_ACD : Affine.Triangle ℝ P := ⟨![A, C, D], hACD⟩
    let E := T_ABD.touchpoint ∅ 2
    let F := T_ACD.touchpoint ∅ 0
    in Concyclic ({B, E, I, F} : Set P) := by
  sorry
