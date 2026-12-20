import Mathlib

noncomputable section
open Real EuclideanGeometry
open scoped Affine

variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MetricSpace P] [NormedAddTorsor V P]

theorem inmo_2021_5 (A B C D E : P)
    -- ABCD is a convex quadrilateral
    (hconv : (line[ℝ, A, B]).SSameSide C D ∧ (line[ℝ, B, C]).SSameSide D A ∧
             (line[ℝ, C, D]).SSameSide A B ∧ (line[ℝ, D, A]).SSameSide B C)
    -- Angle conditions
    (hABD : ∠ A B D = π / 6)
    (hBCA : ∠ B C A = 5 * π / 12)
    (hACD : ∠ A C D = 5 * π / 36)
    -- CD = CB
    (hCD_CB : dist C D = dist C B)
    -- Triangle DAC is non-degenerate
    (hDAC : AffineIndependent ℝ ![D, A, C])
    -- E is on the circumcircle of triangle DAC
    (hE_circ : E ∈ (⟨![D, A, C], hDAC⟩ : Affine.Triangle ℝ P).circumsphere)
    -- E is the second intersection (E ≠ C)
    (hE_ne_C : E ≠ C)
    -- CB is extended beyond B to reach E (B strictly between C and E)
    (hE_beyond : Sbtw ℝ C B E) :
    dist C E = dist B D := by
  sorry
