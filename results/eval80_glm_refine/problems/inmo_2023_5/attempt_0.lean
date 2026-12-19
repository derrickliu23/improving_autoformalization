import Mathlib

noncomputable section
open Real EuclideanGeometry

variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MetricSpace P] [NormedAddTorsor V P]

theorem inmo_2023_5 [Fact (Module.finrank ℝ V = 2)] (n : ℕ) (points : Fin n → P)
    (hdistinct : Function.Injective points) :
    Set.ncard {v : ℤ | ∃ i j : Fin n, i < j ∧
      v = Int.floor (Real.log (dist (points i) (points j)) / Real.log 2)} < 2 * n := by
  sorry
