import Mathlib

open EuclideanGeometry

/-- Defines the problem setup in Lean: Given triangle ABC with centroid G,
  let X and Y be the second intersections of the circumcircles of AGB and AGC
  with line BC (distinct from B and C). Then G is the centroid of triangle AXY. -/
theorem rmo_2016_1_5 : ∀ {V : Type} [NormedAddTorsor V],
    ∀ (A B C : Point V) (G : Point V) (X Y : Point V),
      Centroid G A B C →
      (∃ c1 : Circle V, LiesOn A c1 ∧ LiesOn G c1 ∧ LiesOn B c1 ∧ LiesOn X c1 ∧ X ≠ B ∧ LiesOnLine X (line BC)) →
      (∃ c2 : Circle V, LiesOn A c2 ∧ LiesOn G c2 ∧ LiesOn C c2 ∧ LiesOn Y c2 ∧ Y ≠ C ∧ LiesOnLine Y (line BC)) →
      Centroid G A X Y :=
by sorry
