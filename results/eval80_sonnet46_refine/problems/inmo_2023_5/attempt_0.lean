import Mathlib

noncomputable section
open Real

variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MetricSpace P] [NormedAddTorsor V P]

theorem inmo_2023_5 (n : ℕ) (hn : 1 ≤ n) (points : Fin n → P)
    (hpoints : Function.Injective points) :
    Set.ncard {k : ℤ | ∃ i j : Fin n, i ≠ j ∧
      k = ⌊Real.log (dist (points i) (points j)) / Real.log 2⌋} < 2 * n := by
  sorry
