import Mathlib

open Finset

/-- For a natural number `n`, `T(n)` is the number of subsets of `{1, ..., n}` whose sum is
    exactly half of the total sum `n*(n+1)/2`. This is only possible when that total sum is even.
    We define `T(n)` as the cardinality of the set of subsets `s` of `Icc 1 n` such that
    the sum of elements in `s` equals half the total sum (if the total sum is even); otherwise, zero.
    The statement to formalize is `T(100) > T(99)`. -/
noncomputable def T (n : ℕ) : ℕ :=
  if n * (n + 1) % 2 = 0 then
    #{s ∈ (Icc 1 n : Finset ℕ).powerset | ∑ x in s, x = n * (n + 1) / 2}
  else
    0

theorem rmo_2013_2_6 : T 100 > T 99 := by
  sorry
