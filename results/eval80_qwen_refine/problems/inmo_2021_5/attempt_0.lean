import Mathlib

noncomputable section
open Real EuclideanGeometry
open scoped Affine

variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MetricSpace P] [NormedAddTorsor V P]

theorem inmo_2021_5 (A B C D E : P)
    (hquad : (line[ℝ, A, B]).SSameSide C D ∧ (line[ℝ, B, C]).SSameSide D A ∧
             (line[ℝ, C, D]).SSameSide A B ∧ (line[ℝ, D, A]).SSameSide B C)
    (hABD : ∠ A B D = π / 6)
    (hBCA : ∠ B C A = 5 * π / 12)
    (hACD : ∠ A C D = 5 * π / 36)
    (hCB : CD = CB)
    (hE : E ≠ C ∧ E ∈ line[ℝ, C, B] ∧ E ∈ Affine.Triangle.circumcircle (⟨![D, A, C], by { obtain ⟨_, _, _, h⟩ := hquad; exact h }⟩) ∧ A ≠ D ∧ D ≠ C ∧ C ≠ A) :
    dist C E = dist B D := by
  sorry
