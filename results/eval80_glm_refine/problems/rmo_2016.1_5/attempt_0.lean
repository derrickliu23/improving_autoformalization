import Mathlib

noncomputable section
open Real EuclideanGeometry
open scoped Affine

variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MetricSpace P] [NormedAddTorsor V P]

theorem rmo_2016_1_5 (A B C G X Y : P)
    (hABC : AffineIndependent ℝ ![A, B, C])
    (hG : G = (Finset.univ : Finset (Fin 3)).centroid ℝ ![A, B, C])
    (hAGB : AffineIndependent ℝ ![A, G, B])
    (hAGC : AffineIndependent ℝ ![A, G, C])
    (hX_mem : X ∈ line[ℝ, B, C])
    (hX_circ : X ∈ (⟨![A, G, B], hAGB⟩ : Affine.Triangle ℝ P).circumsphere)
    (hX_ne_B : X ≠ B) (hX_ne_C : X ≠ C)
    (hY_mem : Y ∈ line[ℝ, B, C])
    (hY_circ : Y ∈ (⟨![A, G, C], hAGC⟩ : Affine.Triangle ℝ P).circumsphere)
    (hY_ne_B : Y ≠ B) (hY_ne_C : Y ≠ C) :
    G = (Finset.univ : Finset (Fin 3)).centroid ℝ ![A, X, Y] := by
  sorry
