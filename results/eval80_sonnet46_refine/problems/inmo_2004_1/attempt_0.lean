import Mathlib

noncomputable section
open Real EuclideanGeometry
open scoped Affine

variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MetricSpace P] [NormedAddTorsor V P]

theorem inmo_2004_1 (A B C D K L M N Q : P)
    (hconv : (line[ℝ, A, B]).SSameSide C D ∧ (line[ℝ, B, C]).SSameSide D A ∧
             (line[ℝ, C, D]).SSameSide A B ∧ (line[ℝ, D, A]).SSameSide B C)
    (hK : K = midpoint ℝ A B)
    (hL : L = midpoint ℝ B C)
    (hM : M = midpoint ℝ C D)
    (hN : N = midpoint ℝ D A)
    (ha1 : Q ∈ line[ℝ, B, D])
    (ha2 : Q = midpoint ℝ K M)
    (hb : dist Q A = dist Q B ∧ dist Q B = dist Q C ∧ dist Q C = dist Q D)
    (hc : dist L K * dist C B = dist L M * dist C D) :
    dist A B = dist B C ∧ dist B C = dist C D ∧ dist C D = dist D A ∧
    ∠ D A B = π / 2 ∧ ∠ A B C = π / 2 ∧ ∠ B C D = π / 2 ∧ ∠ C D A = π / 2 := by
  sorry
