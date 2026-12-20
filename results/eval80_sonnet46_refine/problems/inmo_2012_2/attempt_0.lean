import Mathlib

theorem inmo_2012_2 (p1 p2 p3 p4 q1 q2 q3 q4 : ℕ)
    (hp1 : Nat.Prime p1) (hp2 : Nat.Prime p2) (hp3 : Nat.Prime p3) (hp4 : Nat.Prime p4)
    (hq1 : Nat.Prime q1) (hq2 : Nat.Prime q2) (hq3 : Nat.Prime q3) (hq4 : Nat.Prime q4)
    (hp12 : p1 < p2) (hp23 : p2 < p3) (hp34 : p3 < p4)
    (hq12 : q1 < q2) (hq23 : q2 < q3) (hq34 : q3 < q4)
    (hpdiff : p4 - p1 = 8)
    (hqdiff : q4 - q1 = 8)
    (hp1gt : 5 < p1)
    (hq1gt : 5 < q1) :
    30 ∣ (p1 : ℤ) - q1 := by
  sorry
