import Mathlib
open EuclideanGeometry Real Affine

abbrev P := EuclideanSpace ℝ (Fin 2)

noncomputable def reflection_across_line (A E F : P) (hEF : E ≠ F) : P :=
  let v := F - E
  let proj := ((A - E) ⬝ v / (v ⬝ v)) * v
  let foot := E + proj
  foot + (foot - A)

theorem rmo_2010_5 (A B C E F : P)
    (h_ne : ¬ Collinear ℝ ({A, B, C} : Set P))
    (hA : angle B A C = π / 3)
    (hE : Sbtw ℝ A E C)
    (hE_bis : angle A B E = angle E B C)
    (hF : Sbtw ℝ A F B)
    (hF_bis : angle A C F = angle F C B)
    (hEF : E ≠ F) :
    let M := reflection_across_line A E F hEF
    Wbtw ℝ B M C := by sorry
