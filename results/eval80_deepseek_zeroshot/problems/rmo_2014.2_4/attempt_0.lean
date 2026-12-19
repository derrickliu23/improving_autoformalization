import Mathlib.Data.Nat.Prime
import Mathlib.Data.Finset.Basic
import Mathlib.Algebra.BigOperators.Basic
import Mathlib.Data.Rat.Basic

open Finset
open BigOperators

def P (n : ℕ) : ℕ :=
  if h : n ≥ 2 then
    (filter Nat.Prime (range (n + 1))).max' (by
      have h2 : 2 ∈ filter Nat.Prime (range (n + 1)) := by
        simp [h, Nat.prime_two]
      exact ⟨2, h2⟩)
  else 0

def N (n : ℕ) : ℕ :=
  if h : n ≥ 2 then
    Nat.nextPrime (P n + 1)
  else 0

theorem rmo_2014_2_4 (n : ℕ) (hn : 1 < n) (hprime : Nat.Prime (n + 1)) :
    (∑ k in Icc 2 n, (1 : ℚ) / ((P k : ℚ) * (N k : ℚ))) = (n - 1 : ℚ) / (2 * (n : ℚ) + 2) := by
  sorry
