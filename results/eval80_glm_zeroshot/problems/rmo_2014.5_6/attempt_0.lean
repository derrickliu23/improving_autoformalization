import Mathlib

open EuclideanGeometry AffineSubspace Real

theorem rmo_2014_5_6
    (A B C : EuclideanSpace ℝ (Fin 2))
    (h_nc : ¬ Collinear ℝ [A, B, C])
    (h_acute : angle A B C < π / 2 ∧ angle B C A < π / 2 ∧ angle C A B < π / 2) :
    let I := (Triangle.mk A B C).incenter
    let D : EuclideanSpace ℝ (Fin 2) := orthogonalProjection (lineThrough B C) I
    let E : EuclideanSpace ℝ (Fin 2) := orthogonalProjection (lineThrough C A) I
    let F : EuclideanSpace ℝ (Fin 2) := orthogonalProjection (lineThrough A B) I
    let I₁ := (Triangle.mk A F E).incenter
    let I₂ := (Triangle.mk B D F).incenter
    let I₃ := (Triangle.mk C E D).incenter
    (h₁ : ¬ Collinear ℝ [A, F, E])
    (h₂ : ¬ Collinear ℝ [B, D, F])
    (h₃ : ¬ Collinear ℝ [C, E, D]) →
    ∃ X : EuclideanSpace ℝ (Fin 2),
      X ∈ lineThrough I₁ D ∧
      X ∈ lineThrough I₂ E ∧
      X ∈ lineThrough I₃ F :=
  by sorry
