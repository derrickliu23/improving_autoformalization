import Mathlib

open Finset

/-- For a given perimeter `n`, count the number of non-congruent integer-sided triangles.
A triple (a, b, c) represents a triangle if `a ≤ b ≤ c`, `a + b > c` (triangle inequality),
and `a + b + c = n`. Since the triangles are non-congruent and integer-sided, we can assume
an ordering to avoid counting permutations. We count the number of such triples with `a ≤ b ≤ c`. -/
def f (n : ℕ) : ℕ :=
  #{ (a, b, c) ∈ (univ : Finset ℕ) ×ˢ (univ : Finset ℕ) ×ˢ (univ : Finset ℕ) |
      1 ≤ a ∧ 1 ≤ b ∧ 1 ≤ c ∧ a ≤ b ∧ b ≤ c ∧ a + b + c = n ∧ a + b > c }

theorem inmo_2000_6 :
    f(1999) > f(1996) ∧ f(2000) = f(1997) :=
  by sorry
