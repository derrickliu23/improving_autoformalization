import Mathlib

open EuclideanGeometry

/-- Represents a point lying on a segment. -/
def OnSegment {V : Type*} [NormedAddTorsor V Point] (P : Point) (A B : Point) : Prop :=
  ∃ t ∈ Set.Icc 0 1, P = (1 - t) • A + t • B

/-- Centroid of a triangle. -/
def Centroid (A B C : Point) : Point :=
  (A + B + C) / 3

theorem inmo_2014_1 :
  ∀ {V : Type*} [NormedAddTorsor V Point] [InnerProductSpace ℝ V] [FiniteDimensional ℝ V] [Fact (finrank V = 2)],
    ∀ A B C D : Point,
      OnSegment D B C →
      (dist A B + dist B D = dist A C + dist C D) →
      Concyclic B C (Centroid A B D) (Centroid A C D) →
      dist A B = dist A C :=
by sorry
