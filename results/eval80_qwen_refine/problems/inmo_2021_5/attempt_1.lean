import Mathlib

noncomputable section
open Real EuclideanGeometry
open scoped Affine

variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MetricSpace P] [NormedAddTorsor V P]

theorem inmo_2021_5 (A B C D E : P)
    (hconvex : (line[ℝ, A, B]).SSameSide C D ∧ (line[ℝ, B, C]).SSameSide D A ∧
               (line[ℝ, C, D]).SSameSide A B ∧ (line[ℝ, D, A]).SSameSide B C)
    (hABD : ∠ A B D = π / 6)
    (hBCA : ∠ B C A = 5 * π / 12)
    (hACD : ∠ A C D = 5 * π / 36)
    (hCB : dist C B = dist C D)
    (h_tri_DAC : AffineIndependent ℝ ![D, A, C])
    (hE : E ≠ C ∧ E ∈ line[ℝ, C, B] ∧ E ∈ (⟨![D, A, C], h_tri_DAC⟩ : Affine.Triangle ℝ P).circumsphere) :
    dist C E = dist B D := by
  sorry
