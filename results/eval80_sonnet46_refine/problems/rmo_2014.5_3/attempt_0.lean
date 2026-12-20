import Mathlib

noncomputable section
open Real EuclideanGeometry
open scoped Affine

variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MetricSpace P] [NormedAddTorsor V P]

theorem rmo_2014_5_3 (A B C O X Y D E : P)
    (hABC : AffineIndependent ℝ ![A, B, C])
    -- Acute-angled triangle
    (hAcuteA : ∠ B A C < π / 2)
    (hAcuteB : ∠ A B C < π / 2)
    (hAcuteC : ∠ A C B < π / 2)
    -- ∠ABC is the largest angle
    (hMaxB1 : ∠ B A C ≤ ∠ A B C)
    (hMaxB2 : ∠ A C B ≤ ∠ A B C)
    -- O is the circumcenter of ABC
    (hO : O = (⟨![A, B, C], hABC⟩ : Affine.Triangle ℝ P).circumcenter)
    -- X lies on line AC and on the perpendicular bisector of BC
    (hXonAC : X ∈ line[ℝ, A, C])
    (hXeqdist : dist X B = dist X C)
    -- Y lies on line AC and on the perpendicular bisector of AB
    (hYonAC : Y ∈ line[ℝ, A, C])
    (hYeqdist : dist Y A = dist Y B)
    -- D is strictly between A and B, and XD is the internal bisector of ∠AXB
    (hDonAB : Sbtw ℝ A D B)
    (hDbisect : ∠ A X D = ∠ D X B)
    -- E is strictly between B and C, and YE is the internal bisector of ∠BYC
    (hEonBC : Sbtw ℝ B E C)
    (hEbisect : ∠ B Y E = ∠ E Y C)
    -- DE is parallel to AC
    (hDEparAC : line[ℝ, D, E] ∥ line[ℝ, A, C]) :
    -- BO is perpendicular to AC
    inner ℝ (O -ᵥ B) (C -ᵥ A) = 0 := by
  sorry
