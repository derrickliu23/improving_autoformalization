import Mathlib

/-- A number is non-increasing if its digits (from left to right) do not increase. -/
def NonIncreasingDigits (n : Nat) : Prop := by
  let digits := toDigits 10 n;
  digits.length = 6 ∧ List.Nonincreasing digits

/-- Convert a natural number to its list of digits in base b, most significant first. -/
def toDigits (b : Nat) (n : Nat) : List Nat := by
  if n < b then [n]
  else (toDigits b (n / b)) ++ [n % b]

/-- A list is nonincreasing if each element is <= the previous one. -/
def List.Nonincreasing (l : List Nat) : Prop := by
  match l with
  | [] => True
  | [_] => True
  | a :: b :: rest => a ≥ b ∧ (b :: rest).Nonincreasing

/-- The sequence of all 6-digit numbers with non-increasing digits, sorted in increasing order. -/
def NonIncreasingSequence : List Nat :=
  (List.range (10^6) |> List.map id).filter NonIncreasingDigits |>.sort (. ≤ .)

theorem inmo_2005_4 : NonIncreasingSequence.get? 2004 = some 864110 := by sorry
