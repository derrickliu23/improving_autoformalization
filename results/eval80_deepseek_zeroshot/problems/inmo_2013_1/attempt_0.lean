import Mathlib.Geometry.Euclidean.Basic
open EuclideanGeometry
open Set

theorem inmo_2013_1 {V : Type _} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [Fact (finrank ℝ V = 2)]
    {Point : Type _} [MetricSpace Point] [NormedAddTorsor V Point] (O1 O2 R P Q K : Point) (r1 r2 : ℝ)
    (h_r1_pos : 0 < r1) (h_r2_pos : 0 < r2) (hR1 : dist O1 R = r1) (hR2 : dist O2 R = r2)
    (h_tangent : dist O1 O2 = r1 + r2) (hP : dist O2 P = r2) (hQ : dist O1 Q = r1)
    (h_coll1 : Collinear ℝ ({P, O1, K} : Set Point)) (h_coll2 : Collinear ℝ ({Q, O2, K} : Set Point))
    (h_perp1 : inner (P -ᵥ O2) (K -ᵥ P) = 0) (h_perp2 : inner (Q -ᵥ O1) (K -ᵥ Q) = 0)
    (h_dist : dist K P = dist K Q) : dist P R = dist Q R ∧ dist Q R = dist P Q := by
  sorry
