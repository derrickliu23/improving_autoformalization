import Mathlib

theorem inmo_2012_2
    (p1 p2 p3 p4 q1 q2 q3 q4 : ℕ)
    (hp1 : p1.Prime) (hp2 : p2.Prime) (hp3 : p3.Prime) (hp4 : p4.Prime)
    (hq1 : q1.Prime) (hq2 : q2.Prime) (hq3 : q3.Prime) (hq4 : q4.Prime)
    (hp_order : p1 < p2 ∧ p2 < p3 ∧ p3 < p4)
    (hq_order : q1 < q2 ∧ q2 < q3 ∧ q3 < q4)
    (hp_diff : p4 - p1 = 8)
    (hq_diff : q4 - q1 = 8)
    (hp1_gt_5 : 5 < p1)
    (hq1_gt_5 : 5 < q1) :
    p1 ≡ q1 [MOD 30] := by
  sorry
