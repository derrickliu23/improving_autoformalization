import Mathlib
open Nat Finset
open scoped BigOperators

def P (k : ℕ) : ℕ :=
  if k < 2 then 0 else findGreatest Prime k

def N (k : ℕ) : ℕ := nextPrime (P k)

theorem rmo_2014_2_4 (n : ℕ) (hn : n > 1) (hpn : Prime (n + 1)) :
    ∑ k in Icc 2 n, (1 : ℚ) / (P k) / (N k) = (n - 1 : ℚ) / (2 * n + 2) := by
  sorry
