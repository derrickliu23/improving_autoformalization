import Mathlib
import Mathlib.Data.Real.Basic

open Set Function Metric TopologicalSpace

/-- Represents a point in the plane -/
def Point := ℝ × ℝ

/-- Euclidean distance between two points -/
def dist (A B : Point) : ℝ := sqrt ((B.1 - A.1)^2 + (B.2 - A.2)^2)

/-- Midpoint of segment AB -/
def midpoint (A B : Point) : Point := ((A.1 + B.1)/2, (A.2 + B.2)/2)

/-- Vectors from A to B -/
def vec (A B : Point) : ℝ × ℝ := (B.1 - A.1, B.2 - A.2)

/-- Dot product of two vectors -/
def dot (u v : ℝ × ℝ) : ℝ := u.1 * v.1 + u.2 * v.2

/-- Angle ∠ABC in radians via dot product; zero if at vertex with zero vectors -/
def angle (A B C : Point) : ℝ :=
  if B = A ∨ B = C then 0
  else Real.arccos (dot (vec B A) (vec B C) / (dist B A * dist B C))

/-- Three points are collinear if vectors AB and AC are linearly dependent -/
def collinear (A B C : Point) : Prop :=
  (B.1 - A.1) * (C.2 - A.2) = (B.2 - A.2) * (C.1 - A.1)

/-- Perpendicularity: ∠BPC = 90° means vectors PB and PC are orthogonal -/
def perp_at (B P C : Point) : Prop := dot (vec P B) (vec P C) = 0

/-- Equality of angles: ∠BAP = ∠BCP as real numbers in [0, π] -/
def angle_eq (A B C P : Point) : Prop := angle B A P = angle B C P

theorem inmo_2009_1 :
  ∀ (A B C P : Point),
    let M := midpoint A C
    let N := midpoint B C
    perp_at B P C ∧
    angle_eq A B C P ∧
    dist B P = 2 * dist P M →
    collinear A P N :=
  by sorry
