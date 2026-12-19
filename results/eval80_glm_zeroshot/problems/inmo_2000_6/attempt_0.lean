import Mathlib

open Finset

def f (n : ℕ) : ℕ :=
  (filter (fun p : ℕ × ℕ × ℕ =>
    let (a, b, c) := p
    0 < a ∧ a ≤ b ∧ b ≤ c ∧ a + b + c = n ∧ a + b > c)
    (product (range (n + 1)) (product (range (n + 1)) (range (n + 1))))).card

theorem inmo_2000_6 : f 1999 > f 1996 ∧ f 2000 = f 1997 := by sorry
