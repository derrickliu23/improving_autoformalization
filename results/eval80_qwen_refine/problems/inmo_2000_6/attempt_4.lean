import Mathlib

open Finset

def f (n : ℕ) : ℕ :=
  let S := (Finset.range (n + 1)).filter fun x => x ≥ 1
  let T := (S ×ˢ S) ×ˢ S
  T.filter (fun (p, c) =>
    let a := p.1
    let b := p.2
    a ≤ b ∧ b ≤ c ∧ a + b + c = n ∧ a + b > c).card

theorem inmo_2000_6 : f 1999 > f 1996 ∧ f 2000 = f 1997 := by sorry
