import Mathlib

open Nat
open Finset

def isOdd (d : ℕ) : Bool := d % 2 == 1
def isEven (d : ℕ) : Bool := d % 2 == 0

def allDigitsOdd (n : ℕ) : Bool := (Nat.digits 10 n).all isOdd
def allDigitsEven (n : ℕ) : Bool := (Nat.digits 10 n).all isEven

theorem rmo_2009_4 :
    let S : Finset ℕ := Finset.Icc 100 999
    let O := S.filter allDigitsOdd
    let E := S.filter allDigitsEven in
    S.sum id - O.sum id - E.sum id = 370775 := by sorry
