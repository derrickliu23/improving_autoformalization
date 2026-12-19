import Mathlib

open Finset

def contains_block_15 (n : ℕ) : Bool :=
  let a := n / 10000
  let b := n / 1000 % 10
  let c := n / 100 % 10
  let d := n / 10 % 10
  let e := n % 10
  (a == 1 && b == 5) || (b == 1 && c == 5) || (c == 1 && d == 5) || (d == 1 && e == 5)

theorem rmo_2005_4 : ((Icc 10000 99999 : Finset ℕ).filter fun n => 15 ∣ n ∧ contains_block_15 n).card = 479 := by sorry
