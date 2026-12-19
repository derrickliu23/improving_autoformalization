import Mathlib

noncomputable section

open Real EuclideanGeometry
open scoped EuclideanGeometry

inductive Color where
  | red
  | blue
  | green

def toPoint (p : ℤ × ℤ) : EuclideanSpace ℝ (Fin 2) :=
  ![ (p.1 : ℝ), (p.2 : ℝ) ]

theorem inmo_2008_4 (col : ℤ × ℤ → Color)
    (h0 : col (0, 0) = Color.red)
    (h1 : col (0, 1) = Color.blue)
    (h_range : Set.range col = Set.univ) :
    ∃ (a b c : ℤ × ℤ),
      a ≠ b ∧ b ≠ c ∧ a ≠ c ∧
      (∠ (toPoint a) (toPoint b) (toPoint c) = π / 2 ∨
       ∠ (toPoint b) (toPoint c) (toPoint a) = π / 2 ∨
       ∠ (toPoint c) (toPoint a) (toPoint b) = π / 2) ∧
      (col a ≠ col b ∧ col b ≠ col c ∧ col a ≠ col c) := by
  sorry
