import Mathlib

noncomputable section
open Real EuclideanGeometry
open scoped Affine

variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MetricSpace P] [NormedAddTorsor V P]

-- Let ABC be an acute-angled triangle in which ∠ABC is the largest angle.
-- Let O be its circumcentre.
-- The perpendicular bisectors of BC and AB meet AC at X and Y respectively.
-- The internal bisectors of ∠AXB and ∠BYC meet AB and BC at D and E respectively.
-- Prove that BO is perpendicular to AC if DE is parallel to AC.
theorem rmo_2014_5_3 (A B C O X Y D E : P)
    (hABC : AffineIndependent ℝ ![A, B, C])
    (hAcute : ∠ A B C < π / 2 ∧ ∠ B C A < π / 2 ∧ ∠ C A B < π / 2)
    (hLargest : ∠ A B C > ∠ B C A ∧ ∠ A B C > ∠ C A B)
    (hO : O = (⟨![A, B, C], hABC⟩ : Affine.Triangle ℝ P).circumcenter)
    (hX : Sbtw ℝ A X C ∧ dist X B = dist X C)
    (hY : Sbtw ℝ A Y C ∧ dist Y A = dist Y B)
    (hD : Sbtw ℝ A D B ∧ ∠ A X D = ∠ D X B)
    (hE : Sbtw ℝ B E C ∧ ∠ B Y E = ∠ E Y C)
    (hPar : line[ℝ, D, E] ∥ line[ℝ, A, C]) :
    inner ℝ (O -ᵥ B) (C -ᵥ A) = 0 := by
  sorry
