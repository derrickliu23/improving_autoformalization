import Mathlib

noncomputable section
open Real EuclideanGeometry
open scoped Affine

variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MetricSpace P] [NormedAddTorsor V P]

theorem rmo_2013_2_5 (n : ℕ) [NeZero n] (hn : 3 ≤ n) (v : ZMod n → P) :
    let a := fun i => dist (v i) (v (i + 1))
    let p := ∑ i : ZMod n, a i
    ∑ i : ZMod n, a i / (p - a i) < 2 := by
  sorry
