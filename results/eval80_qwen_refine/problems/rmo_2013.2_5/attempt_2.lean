import Mathlib

noncomputable section
open Real EuclideanGeometry
open scoped Affine

variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MetricSpace P] [NormedAddTorsor V P]

theorem rmo_2013_2_5 (n : ℕ) (h : 3 ≤ n) [Fact (0 < n)] (A : ZMod n → P) (a : ZMod n → ℝ)
    (hpos : ∀ i, 0 < a i)
    (hside : ∀ i, dist (A i) (A (i + 1)) = a i)
    (p : ℝ) (hp : p = ∑ i, a i)
    (denom : ZMod n → ℝ) (hdenom : ∀ i, denom i = p - a i) :
    ∑ i, a i / denom i < 2 := by
  sorry
