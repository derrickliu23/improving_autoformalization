import Mathlib

inductive Color : Type
  | red
  | blue
  | green

open Color

def dot (a b : ℤ × ℤ) : ℤ := a.1 * b.1 + a.2 * b.2

def IsRightTriangle (a b c : ℤ × ℤ) : Prop :=
  dot (b - a) (c - a) = 0 ∨ dot (a - b) (c - b) = 0 ∨ dot (a - c) (b - c) = 0

theorem inmo_2008_4 : ∀ (f : ℤ × ℤ → Color), f (0,0) = red → f (0,1) = blue → (∃ p, f p = green) → ∃ a b c, f a = red ∧ f b = blue ∧ f c = green ∧ a ≠ b ∧ a ≠ c ∧ b ≠ c ∧ IsRightTriangle a b c := by
  sorry
