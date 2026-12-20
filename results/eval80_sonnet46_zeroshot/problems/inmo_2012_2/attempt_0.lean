import Mathlib

theorem inmo_2012_2 (p1 p2 p3 p4 q1 q2 q3 q4 : ℕ)
    (hp1 : Nat.Prime p1) (hp2 : Nat.Prime p2) (hp3 : Nat.Prime p3) (hp4 : Nat.Prime p4)
    (hq1 : Nat.Prime q1) (hq2 : Nat.Prime q2) (hq3 : Nat.Prime q3) (hq4 : Nat.Prime q4)
    (hpord : p1 < p2 ∧ p2 < p3 ∧ p3 < p4)
    (hqord : q1 < q2 ∧ q2 < q3 ∧ q3 < q4)
    (hpdiff : p1 + 8 = p4)
    (hqdiff : q1 + 8 = q4)
    (hp1gt : 5 < p1)
    (hq1gt : 5 < q1) :
    (30 : ℤ) ∣ (p1 : ℤ) - (q1 : ℤ) := by sorry
