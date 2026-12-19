import Mathlib

noncomputable section
open Real EuclideanGeometry

inductive Color | red | blue | green
open Color

theorem inmo_2008_4 (Col : ℤ × ℤ → Color)
    (hSurj : Function.Surjective Col)
    (hRed : Col (0, 0) = red)
    (hBlue : Col (0, 1) = blue) :
    ∃ A B C : ℤ × ℤ,
      let P := !₂[(A.1 : ℝ), (A.2 : ℝ)]
      let Q := !₂[(B.1 : ℝ), (B.2 : ℝ)]
      let R := !₂[(C.1 : ℝ), (C.2 : ℝ)]
      AffineIndependent ℝ ![P, Q, R] ∧
      (∠ P Q R = π / 2 ∨ ∠ Q R P = π / 2 ∨ ∠ R P Q = π / 2) ∧
      Col A ≠ Col B ∧ Col B ≠ Col C ∧ Col C ≠ Col A :=
  by sorry
