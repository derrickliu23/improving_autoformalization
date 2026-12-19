import Mathlib.Geometry.Euclidean.Basic
import Mathlib.Geometry.Euclidean.Triangle
import Mathlib.Geometry.Euclidean.Reflection

open EuclideanGeometry
open AffineSubspace

theorem rmo_2013_4_5 (A B C Q R : P) 
    (h_ind : AffineIndependent ℝ ![A, B, C])
    (h_ind_ABP : AffineIndependent ℝ ![A, B, reflection (affineSpan ℝ ({B, C} : Set P)) A])
    (h_ind_ACP : AffineIndependent ℝ ![A, C, reflection (affineSpan ℝ ({B, C} : Set P)) A])
    (h_ind_PQR : AffineIndependent ℝ ![reflection (affineSpan ℝ ({B, C} : Set P)) A, Q, R]) :
    let tr_ABC : Triangle P := ⟨A, B, C, h_ind⟩
    let P_point : P := reflection (affineSpan ℝ ({B, C} : Set P)) A
    let tr_ABP : Triangle P := ⟨A, B, P_point, h_ind_ABP⟩
    let tr_ACP : Triangle P := ⟨A, C, P_point, h_ind_ACP⟩
    let tr_PQR : Triangle P := ⟨P_point, Q, R, h_ind_PQR⟩
    (Q ∈ tr_ABP.circumcircle) → 
    (Q ∈ affineSpan ℝ ({B, tr_ABC.orthocenter} : Set P)) → 
    (Q ≠ B) → 
    (R ∈ tr_ACP.circumcircle) → 
    (R ∈ affineSpan ℝ ({C, tr_ABC.orthocenter} : Set P)) → 
    (R ≠ C) → 
    tr_ABC.orthocenter = tr_PQR.incenter := by
  sorry
