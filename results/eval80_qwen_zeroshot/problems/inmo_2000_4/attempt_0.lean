import Mathlib

open Real Set Function

/-- Representing points in the plane as complex numbers for convenience -/
def Pt := ℂ

/-- Euclidean distance between two points -/
def dist (z₁ z₂ : Pt) : ℝ := complex.abs (z₂ - z₁)

/-- Angle ∠ABC measured in degrees, using argument of complex numbers -/
def angle (A B C : Pt) : ℝ :=
  let v1 := A - B
  let v2 := C - B
  ((Complex.arg v2 - Complex.arg v1) * 180 / π + 360) % 360

/-- Avoid using mod for angle comparison; instead, define directed difference modulo 360 -/
def angleDiff (α β : ℝ) : ℝ := ((α - β) + 180) % 360 - 180

theorem inmo_2000_4 :
  ∀ (P Q R S : Pt),
    dist P Q = dist R S ∧
    (√3 + 1) * dist Q R = dist S P ∧
    angleDiff (angle R S P) (angle S P Q) = 30 →
    angleDiff (angle P Q R) (angle Q R S) = 90 :=
  by sorry
