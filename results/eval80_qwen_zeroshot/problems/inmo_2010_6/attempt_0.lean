import Mathlib

def inmo_2010_6_seq : Nat → Nat
| 0 => 0
| 1 => 1
| n + 2 => 2 * inmo_2010_6_seq (n + 1) + inmo_2010_6_seq n

theorem inmo_2010_6 :
  (∀ m > 0, ∀ j ≤ m, (2 * inmo_2010_6_seq m) ∣ (inmo_2010_6_seq (m + j) + ((-1 : Int)^j * inmo_2010_6_seq (m - j)))) ∧
  (∀ n k, 2^k ∣ n → 2^k ∣ inmo_2010_6_seq n) :=
by sorry
