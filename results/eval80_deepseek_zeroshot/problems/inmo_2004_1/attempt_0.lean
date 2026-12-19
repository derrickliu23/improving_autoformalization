import Mathlib.Geometry.Euclidean.Basic
import Mathlib.Geometry.Euclidean.Orientation

open EuclideanGeometry
open Orientation
open Set

theorem inmo_2004_1 (A B C D Q : EuclideanSpace ℝ (Fin 2)) :
    let o := EuclideanSpace.orientation (Fin 2) ℝ in
    let K := midpoint ℝ A B in
    let L := midpoint ℝ B C in
    let M := midpoint ℝ C D in
    o.pos A B C → 
    o.pos B C D → 
    o.pos C D A → 
    o.pos D A B → 
    Q = midpoint ℝ K M → 
    Q ∈ segment ℝ B D → 
    (dist Q A = dist Q B ∧ dist Q B = dist Q C ∧ dist Q C = dist Q D) → 
    dist L K * dist C B = dist L M * dist C D → 
    (dist A B = dist B C ∧ dist B C = dist C D ∧ dist C D = dist D A ∧
     ∠ A B C = π/2 ∧ ∠ B C D = π/2 ∧ ∠ C D A = π/2 ∧ ∠ D A B = π/2) := by
  sorry
