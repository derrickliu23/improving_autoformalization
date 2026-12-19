import Mathlib

inductive Color : Type where
  | Red | Blue | Green

def dot (a b : ℤ × ℤ) : ℤ := a.1 * b.1 + a.2 * b.2

theorem inmo_2008_4
    (f : ℤ × ℤ → Color)
    (h0 : f (0,0) = Color.Red)
    (h1 : f (0,1) = Color.Blue)
    (hGreen : ∃ p, f p = Color.Green) :
    ∃ A B C : ℤ × ℤ,
      A ≠ B ∧ B ≠ C ∧ C ≠ A ∧
      f A ≠ f B ∧ f B ≠ f C ∧ f A ≠ f C ∧
      (dot (B - A) (C - A) = 0 ∨ dot (A - B) (C - B) = 0 ∨ dot (A - C) (B - C) = 0) :=
  by sorry
