import Mathlib
import Mathlib.Geometry.Euclidean.Angle.Unoriented.Affine

open EuclideanGeometry

theorem inmo_2000_4
    (P Q R S : EuclideanSpace ℝ (Fin 2))
    (h_convex : Convex ℝ (convexHull ℝ (Set.range ![P, Q, R, S])))
    (hPQ_eq_RS : dist P Q = dist R S)
    (hQR_SP : (Real.sqrt 3 + 1) * dist Q R = dist S P)
    (h_angle_diff : angle R S P - angle S P Q = Real.pi / 6) :
    angle P Q R - angle Q R S = Real.pi / 2 :=
  by sorry
