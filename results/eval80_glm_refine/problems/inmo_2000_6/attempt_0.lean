import Mathlib

open Finset

/-- The number of non-congruent integer-sided triangles with perimeter n.
    We count triples of side lengths (a, b, c) with:
    - positive lengths (1 ≤ a, b, c)
    - fixed perimeter (a + b + c = n)
    - non-degeneracy (triangle inequality a + b > c)
    - non-congruent representation (a ≤ b ≤ c)
    The triangle inequality reduces to a + b > c under a ≤ b ≤ c.
    The search space for sides given perimeter n is bounded by n. -/
def f (n : ℕ) : ℕ :=
  ((Icc 1 n) ×ˢ ((Icc 1 n) ×ˢ (Icc 1 n))).filter
    (fun (a, b, c) => a ≤ b ∧ b ≤ c ∧ a + b + c = n ∧ a + b > c) |>.card

theorem inmo_2000_6 : f 1999 > f 1996 ∧ f 2000 = f 1997 := by
  sorry
