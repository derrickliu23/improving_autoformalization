import Mathlib

noncomputable section
open Real

variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MetricSpace P] [NormedAddTorsor V P]

theorem inmo_2023_5 (n : ℕ) (S : Finset P) (hS : S.card = n) :
    Set.ncard {k : ℤ | ∃ p ∈ S, ∃ q ∈ S, p ≠ q ∧ k = ⌊Real.log (dist p q) / Real.log 2⌋} < 2 * n := by
  sorry
