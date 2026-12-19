import Mathlib

open Finset

/-- For a given perimeter `n`, count the number of non-congruent integer-sided triangles.
A triple (a, b, c) with `a ≤ b ≤ c` forms a valid triangle iff `a + b > c` and `a + b + c = n`.
We iterate over all possible side lengths in `1..n` and count valid triples up to congruence (via ordering). -/
def f (n : ℕ) : ℕ :=
  let S := (Finset.range (n + 1)).filter (· ≥ 1); -- sides at least 1, at most n
  let triples := S ×ˢ S ×ˢ S;
  (triples.filter fun abc =>
    let a := abc.1.1; let b := abc.1.2; let c := abc.2
    a ≤ b ∧ b ≤ c ∧ a + b + c = n ∧ a + b > c).card

theorem inmo_2000_6 :
    f(1999) > f(1996) ∧ f(2000) = f(1997) :=
  by sorry
