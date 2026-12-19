import Mathlib

noncomputable section
open Real EuclideanGeometry
open scoped Affine

variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MetricSpace P] [NormedAddTorsor V P]

theorem rmo_2016_1_5 (A B C G X Y : P)
    (hABC : AffineIndependent ℝ ![A, B, C])
    (hG : G = Finset.univ.centroid ℝ (fun i : Fin 3 => ![A, B, C] i))
    (hX : X ≠ B ∧ X ≠ C ∧ X ∈ line[ℝ, B, C] ∧ X ∈ (⟨![A, G, B], hABC.imp (by simp)⟩ : Affine.Triangle ℝ P).circumsphere)
    (hY : Y ≠ B ∧ Y ≠ C ∧ Y ∈ line[ℝ, B, C] ∧ Y ∈ (⟨![A, G, C], hABC.imp (by simp)⟩ : Affine.Triangle ℝ P).circumsphere) :
    G = Finset.univ.centroid ℝ ![A, X, Y] := by
  sorry
