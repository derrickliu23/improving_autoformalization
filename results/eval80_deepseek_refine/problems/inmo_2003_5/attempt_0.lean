import Mathlib

noncomputable section
open Real EuclideanGeometry

variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MetricSpace P] [NormedAddTorsor V P]

noncomputable def triangle_area (A B C : P) : ℝ :=
  let a := dist B C
  let b := dist C A
  let c := dist A B
  let s := (a + b + c) / 2
  Real.sqrt (s * (s - a) * (s - b) * (s - c))

theorem inmo_2003_5 (A B C A1 B1 C1 : P)
  (hABC : AffineIndependent ℝ ![A, B, C])
  (hA1B1C1 : AffineIndependent ℝ ![A1, B1, C1])
  (hB1C1 : dist B1 C1 = dist B C + dist C A / 2)
  (hC1A1 : dist C1 A1 = dist C A + dist A B / 2)
  (hA1B1 : dist A1 B1 = dist A B + dist B C / 2) :
  triangle_area A1 B1 C1 ≥ (9/4) * triangle_area A B C := by
  sorry
