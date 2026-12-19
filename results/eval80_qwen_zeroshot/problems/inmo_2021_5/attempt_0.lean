import Mathlib
import Mathlib.EuclideanGeometry.Basic
import Mathlib.EuclideanGeometry.Circle

open EuclideanGeometry ℝ (point vector) Model

-- Define the problem setup in Lean using Euclidean plane geometry
-- We work in the plane with points A, B, C, D, E satisfying given angle and length conditions.

theorem inmo_2021_5 : 
  ∀ (A B C D E : Point ℝ) (_ : ConvexQuadrilateral A B C D),
  let ∠ABD := angle B A D;
  let ∠BCA := angle C B A;
  let ∠ACD := angle C A D;
  (∠ABD = (30 : ℝ) * Real.pi / 180) →
  (∠BCA = (75 : ℝ) * Real.pi / 180) →
  (∠ACD = (25 : ℝ) * Real.pi / 180) →
  (dist C D = dist C B) →
  (Cyc C D A E ∧ B ≠ C ∧ E ≠ C ∧ E ≠ A ∧ E ≠ D ∧ (B ∈ line C E)) →
  dist C E = dist B D :=
by sorry
