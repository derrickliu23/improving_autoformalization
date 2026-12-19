import Mathlib
open Finset
open List

def non_increasing_digits (n : ℕ) : Bool :=
  List.Chain' (· ≥ ·) (Nat.digits 10 n).reverse

def S : Finset ℕ :=
  (Icc 100000 999999).filter (fun n => non_increasing_digits n)

theorem inmo_2005_4 : (S.sort (· ≤ ·)).get? 2004 = some 864110 := by
  sorry
