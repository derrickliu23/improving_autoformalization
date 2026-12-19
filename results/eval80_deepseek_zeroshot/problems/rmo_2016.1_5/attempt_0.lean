import Mathlib.Geometry.Euclidean.Basic
import Mathlib.Geometry.Euclidean.Circumcenter

open EuclideanGeometry

variable {E : Type _} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [MetricSpace E] [NormedAddTorsor E E]

theorem rmo_2016_1_5 (A B C G X Y : E)
    (h_aff : AffineIndependent ℝ ![A, B, C])
    (hG : G = (1/3 : ℝ) • A + (1/3 : ℝ) • B + (1/3 : ℝ) • C)
    (hAGB : AffineIndependent ℝ ![A, G, B])
    (hAGC : AffineIndependent ℝ ![A, G, C])
    (hX1 : X ∈ circumsphere ![A, G, B])
    (hX2 : Collinear ℝ ({B, C, X} : Set E))
    (hX3 : X ≠ B) (hX4 : X ≠ C)
    (hY1 : Y ∈ circumsphere ![A, G, C])
    (hY2 : Collinear ℝ ({B, C, Y} : Set E))
    (hY3 : Y ≠ B) (hY4 : Y ≠ C) :
    G = (1/3 : ℝ) • A + (1/3 : ℝ) • X + (1/3 : ℝ) • Y := by
  sorry
