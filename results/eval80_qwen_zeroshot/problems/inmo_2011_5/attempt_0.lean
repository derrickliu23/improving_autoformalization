import Mathlib
open Circle

/-- Midpoint of an arc not containing the opposite point on a circle -/
def arcMidpoint (A B C : Point) (h : Circle) : Point := sorry

/-- The diagonals AC and BD intersect at a point -/
def diagonalsConcurrent (A B C D : Point) : Prop := ∃ P, P ∈ Segment A C ∧ P ∈ Segment B D

/-- The segments EG and FH intersect at a point -/
def arcsMidpointsConcurrent (A B C D : Point) (h : Circle) : Prop :=
  let E := arcMidpoint A B C h;
  let F := arcMidpoint B C D h;
  let G := arcMidpoint C D A h;
  let H := arcMidpoint D A B h;
  ∃ P, P ∈ Segment E G ∧ P ∈ Segment F H

/-- Concurrentness of both diagonals and arc midpoints lines -/
def allConcurrent (A B C D : Point) (h : Circle) : Prop :=
  ∃ P, P ∈ Segment A C ∧ P ∈ Segment B D ∧ P ∈ Segment (arcMidpoint A B C h) (arcMidpoint C D A h) ∧ P ∈ Segment (arcMidpoint B C D h) (arcMidpoint D A B h)

theorem inmo_2011_5 : ∀ (A B C D : Point) (Γ : Circle),
  CyclicQuad A B C D Γ →
  let E := arcMidpoint A B C Γ;
  let F := arcMidpoint B C D Γ;
  let G := arcMidpoint C D A Γ;
  let H := arcMidpoint D A B Γ;
  (dist A C * dist B D = dist E G * dist F H) →
  allConcurrent A B C D Γ :=
by sorry
