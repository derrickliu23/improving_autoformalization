import Mathlib

theorem inmo_2012_2 (p1 p2 p3 p4 : ℕ) (hp1_prime : Nat.Prime p1) (hp2_prime : Nat.Prime p2) (hp3_prime : Nat.Prime p3) (hp4_prime : Nat.Prime p4)
    (hp_lt12 : p1 < p2) (hp_lt23 : p2 < p3) (hp_lt34 : p3 < p4) (hp_diff : p4 - p1 = 8) (hp1_gt : p1 > 5)
    (q1 q2 q3 q4 : ℕ) (hq1_prime : Nat.Prime q1) (hq2_prime : Nat.Prime q2) (hq3_prime : Nat.Prime q3) (hq4_prime : Nat.Prime q4)
    (hq_lt12 : q1 < q2) (hq_lt23 : q2 < q3) (hq_lt34 : q3 < q4) (hq_diff : q4 - q1 = 8) (hq1_gt : q1 > 5) :
    30 ∣ (p1 : ℤ) - (q1 : ℤ) := by
  sorry
