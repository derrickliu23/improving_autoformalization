import Mathlib

noncomputable section
open Real EuclideanGeometry
open scoped Affine

variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MetricSpace P] [NormedAddTorsor V P]

theorem inmo_2004_1 (A B C D K L M N Q : P)
    (hK : K = midpoint ℝ A B)
    (hL : L = midpoint ℝ B C)
    (hM : M = midpoint ℝ C D)
    (hN : N = midpoint ℝ D A)
    (hQ_on_KM : Q ∈ line[ℝ, K, M])
    (hQ_mid_KM : Q = midpoint ℝ K M)
    (hQA_QB_QC_QD : dist Q A = dist Q B ∧ dist Q B = dist Q C ∧ dist Q C = dist Q D)
    (hRatio : dist L K / dist L M = dist C D / dist C B) :
    dist A B = dist B C ∧ dist B C = dist C D ∧ dist C D = dist D A ∧
    ∠ A B C = π / 2 ∧ ∠ B C D = π / 2 ∧ ∠ C D A = π / 2 ∧ ∠ D A B = π / 2 := by
  sorry
