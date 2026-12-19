import Mathlib

open Finset

/-- Count the number of non-congruent integer-sided triangles with perimeter n.
We assume a ≤ b ≤ c to avoid counting congruent triangles multiple times.
Conditions: a, b, c ≥ 1, a + b + c = n, a ≤ b ≤ c, and a + b > c (triangle inequality). -/
def f (n : ℕ) : ℕ :=
  let S := (range (n + 1)).filter (· ≥ 1); -- possible side lengths: 1 to n
  let triples := (S ×ˢ S) ×ˢ S;
  (triples.filter fun ((a, b), c) =>
    a ≤ b ∧ b ≤ c ∧ a + b + c = n ∧ a + b > c).card

theorem inmo_2000_6 :
    f(1999) > f(1996) ∧ f(2000) = f(1997) :=
  by sorry
