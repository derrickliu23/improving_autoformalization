import Mathlib

noncomputable section
open Real EuclideanGeometry
open scoped Affine

variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MetricSpace P] [NormedAddTorsor V P] [DecidableEq P]

theorem rmo_2016_1_5 (A B C G X Y : P)
    (hABC : AffineIndependent ℝ ![A, B, C])
    (hG : G = Finset.centroid ℝ ({A, B, C} : Finset P) id)
    (hAGB : AffineIndependent ℝ ![A, G, B])
    (hAGC : AffineIndependent ℝ ![A, G, C])
    (hX : X ∈ line[ℝ, B, C])
    (hX_circ : X ∈ (⟨![A, G, B], hAGB⟩ : Affine.Triangle ℝ P).circumsphere)
    (hX_ne_B : X ≠ B)
    (hX_ne_C : X ≠ C)
    (hY : Y ∈ line[ℝ, B, C])
    (hY_circ : Y ∈ (⟨![A, G, C], hAGC⟩ : Affine.Triangle ℝ P).circumsphere)
    (hY_ne_B : Y ≠ B)
    (hY_ne_C : Y ≠ C)
    (hXY : X ≠ Y)
    (hAXY : AffineIndependent ℝ ![A, X, Y]) :
    G = Finset.centroid ℝ ({A, X, Y} : Finset P) id := by
  sorry
