import Mathlib

open EuclideanGeometry

def IsConvexQuadrilateral {P : Type*} [EuclideanPlane P] (A B C D : P) : Prop :=
  A ≠ B ∧ B ≠ C ∧ C ≠ D ∧ D ≠ A ∧ A ≠ C ∧ B ≠ D ∧
  ¬ Collinear A B C ∧ ¬ Collinear B C D ∧ ¬ Collinear C D A ∧ ¬ Collinear D A B ∧
  Disjoint (openSegment A B) (openSegment C D) ∧
  Disjoint (openSegment B C) (openSegment D A) ∧
  ∃ p, p ∈ openSegment A C ∧ p ∈ openSegment B D

theorem inmo_2021_5
    {P : Type*} [EuclideanPlane P]
    (A B C D E : P)
    (h_conv : IsConvexQuadrilateral A B C D)
    (h_angle1 : ∠ A B D = Real.pi / 6)
    (h_angle2 : ∠ B C A = 5 * Real.pi / 12)
    (h_angle3 : ∠ A C D = 5 * Real.pi / 36)
    (h_eq : dist C D = dist C B)
    (h_col : Collinear C B E)
    (h_betw : B ∈ openSegment C E)
    (h_circ : E ∈ Circumcircle D A C)
    (h_ne : ¬ Collinear D A C)
    : dist C E = dist B D :=
  by sorry
