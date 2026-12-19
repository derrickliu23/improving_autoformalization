import Mathlib

open Classical Real

theorem inmo_2023_5 (S : Finset (EuclideanSpace ℝ (Fin 2))) (hn : 1 ≤ S.card) :
    (S.offDiag.image (fun p => Int.floor (Real.log2 (dist p.1 p.2)))).card < 2 * S.card := by sorry
