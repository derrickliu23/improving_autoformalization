import Mathlib.Geometry.Euclidean.Basic
import Mathlib.Data.Real.Pi

theorem rmo_2013_1_5 {P : Type*} [InnerProductSpace ℝ P]
    (A B C D E : P)
    (hne1 : A ≠ B) (hne2 : A ≠ C) (hne3 : B ≠ C)
    (hABAC : dist A B = dist A C)
    (hright : ∠ B A C = π/2)
    (hD : D ∈ segment ℝ B C)
    (hE : E ∈ segment ℝ B C)
    (hratio : ∃ k : ℝ, 0 < k ∧ dist B D = 3*k ∧ dist D E = 5*k ∧ dist E C = 4*k)
    (horder : dist B D + dist D E + dist E C = dist B C)
    : ∠ D A E = π/4 := by sorry
