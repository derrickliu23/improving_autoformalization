import Mathlib

theorem inmo_2004_6 : Odd (Nat.card { t : Nat × Nat × Nat × Nat × Nat | 
  let a := t.1.1.1.1; let b := t.1.1.1.2; let c := t.1.1.2; let d := t.1.2; let e := t.2;
  a > 0 ∧ b > 0 ∧ c > 0 ∧ d > 0 ∧ e > 0 ∧ 
  a * b * c * d * e = 5 * (b * c * d * e + a * c * d * e + a * b * d * e + a * b * c * e + a * b * c * d) }) := by sorry
