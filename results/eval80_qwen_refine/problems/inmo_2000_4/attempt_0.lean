import Mathlib

noncomputable section
open Real EuclideanGeometry
open scoped Affine

variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MetricSpace P] [NormedAddTorsor V P]

theorem inmo_2000_4 (P Q R S : P)
    (h_quad : (line[ℝ, P, Q]).SSameSide R S ∧ (line[ℝ, Q, R]).SSameSide S P ∧
              (line[ℝ, R, S]).SSameSide P Q ∧ (line[ℝ, S, P]).SSameSide Q R)
    (h_pq_rs : dist P Q = dist R S)
    (h_qr_sp : (√3 + 1) * dist Q R = dist S P)
    (h_angles_diff : ∠ R S P - ∠ S P Q = π / 6) :
    ∠ P Q R - ∠ Q R S = π / 2 := by
  sorry
