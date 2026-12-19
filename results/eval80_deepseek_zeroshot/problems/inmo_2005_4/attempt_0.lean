import Mathlib

open List

def nonIncreasing : List ℕ → Bool
  | [] => true
  | [x] => true
  | x::y::xs => x ≥ y && nonIncreasing (y::xs)

def is_valid (n : ℕ) : Bool :=
  100000 ≤ n ∧ n ≤ 999999 ∧
  nonIncreasing ((Nat.digits 10 n).reverse)

theorem inmo_2005_4 :
  let valid_set : Finset ℕ := (Finset.Icc 100000 999999).filter is_valid in
  let sorted_list := valid_set.sort (· ≤ ·) in
  have h : 2004 < sorted_list.length := by native_decide
  sorted_list.get ⟨2004, h⟩ = 864110 := by
  native_decide
