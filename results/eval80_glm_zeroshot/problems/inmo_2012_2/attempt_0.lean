import Mathlib

open Nat

theorem inmo_2012_2 (p1 p2 p3 p4 q1 q2 q3 q4 : ℕ)
    (hp1 : Prime p1) (hp2 : Prime p2) (hp3 : Prime p3) (hp4 : Prime p4)
    (hq1 : Prime q1) (hq2 : Prime q2) (hq3 : Prime q3) (hq4 : Prime q4)
    (hpgt : p1 > 5) (hqgt : q1 > 5)
    (hpord : p1 < p2 ∧ p2 < p3 ∧ p3 < p4)
    (hqord : q1 < q2 ∧ q2 < q3 ∧ q3 < q4)
    (hpgap : p4 - p1 = 8)
    (hqgap : q4 - q1 = 8) :
    (30 : ℤ) ∣ (p1 : ℤ) - q1 := by sorry
