import Mathlib

noncomputable section
open Real EuclideanGeometry
open scoped Affine

variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MetricSpace P] [NormedAddTorsor V P]

theorem inmo_2003_5 (A B C A₁ B₁ C₁ : P)
    (hABC : AffineIndependent ℝ ![A, B, C])
    (hA₁B₁C₁ : AffineIndependent ℝ ![A₁, B₁, C₁])
    (hBC : dist B₁ C₁ = dist B C + dist C A / 2)
    (hCA : dist C₁ A₁ = dist C A + dist A B / 2)
    (hAB : dist A₁ B₁ = dist A B + dist B C / 2) :
    1 / 2 * dist B₁ C₁ * dist C₁ A₁ * Real.sin (∠ B₁ C₁ A₁) ≥
    9 / 4 * (1 / 2 * dist B C * dist C A * Real.sin (∠ B C A)) := by
  sorry
