import Mathlib

noncomputable section
open Real EuclideanGeometry
open scoped Affine

variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MetricSpace P] [NormedAddTorsor V P]

theorem rmo_2014_5_6 (A B C : P) (hT : AffineIndependent ℝ ![A, B, C])
    (hAcuteA : ∠ B A C < π / 2) (hAcuteB : ∠ A B C < π / 2) (hAcuteC : ∠ A C B < π / 2) :
    let T : Affine.Triangle ℝ P := ⟨![A, B, C], hT⟩;
    let D : P := T.touchpoint (∅ : Finset (Fin 3)) 0;
    let E : P := T.touchpoint (∅ : Finset (Fin 3)) 1;
    let F : P := T.touchpoint (∅ : Finset (Fin 3)) 2
    in ∀ (h1 : AffineIndependent ℝ ![A, F, E])
        (h2 : AffineIndependent ℝ ![B, D, F])
        (h3 : AffineIndependent ℝ ![C, E, D]),
        let I₁ : P := (⟨![A, F, E], h1⟩ : Affine.Triangle ℝ P).incenter;
        let I₂ : P := (⟨![B, D, F], h2⟩ : Affine.Triangle ℝ P).incenter;
        let I₃ : P := (⟨![C, E, D], h3⟩ : Affine.Triangle ℝ P).incenter
        in ∃ X : P, X ∈ line[ℝ, I₁, D] ∧ X ∈ line[ℝ, I₂, E] ∧ X ∈ line[ℝ, I₃, F] := by
  sorry
