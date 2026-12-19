import Mathlib

def isSolution (a b c d e : ℕ) : Prop :=
  a * b * c * d * e = 5 * (b * c * d * e + a * c * d * e + a * b * d * e + a * b * c * e + a * b * c * d) ∧
  0 < a ∧ 0 < b ∧ 0 < c ∧ 0 < d ∧ 0 < e

theorem inmo_2004_6 :
    Odd (Set.ncard {t : ℕ × ℕ × ℕ × ℕ × ℕ | 
      isSolution t.1 t.2.1 t.2.2.1 t.2.2.2.1 t.2.2.2.2}) := by sorry
