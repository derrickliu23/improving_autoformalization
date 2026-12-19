import Mathlib

open Classical Set Function Real

/-- Define the concurrency of three lines using a common point of intersection -/
def lines_concurrent {V : Type*} [AddCommGroup V] [InnerProductSpace ℝ V] (P1 P2 P3 Q1 Q2 Q3 : V) : Prop :=
  ∃ X : V, X ∈ line P1 P2 ∧ X ∈ line Q1 Q2 ∧ X ∈ line P3 Q3

/-- Informal problem statement formalized:
  In an acute-angled triangle ABC, let D, E, F be the touchpoints of the incircle with BC, CA, AB respectively.
  Let I₁, I₂, I₃ be the incenters of triangles AFE, BDF, CED respectively.
  Then lines I₁D, I₂E, I₃F are concurrent.
-/
theorem rmo_2014_5_6 : 
  ∀ (A B C : EuclideanSpace ℝ (Fin 2)) 
    (h_triangle : ¬collinear ℝ ![A, B, C])
    (h_acute : ∠ A B C < π / 2 ∧ ∠ B C A < π / 2 ∧ ∠ C A B < π / 2),
    let I := incenter A B C;
    let r := inradius A B C;
    let D := circle.tangent_point (line B C) (incircle A B C);
    let E := circle.tangent_point (line C A) (incircle A B C);
    let F := circle.tangent_point (line A B) (incircle A B C);
    let I₁ := incenter A F E;
    let I₂ := incenter B D F;
    let I₃ := incenter C E D;
    lines_concurrent I₁ D I₂ E I₃ F :=
by sorry
