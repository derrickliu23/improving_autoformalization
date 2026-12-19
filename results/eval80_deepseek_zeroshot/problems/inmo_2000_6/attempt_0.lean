import Mathlib

open Finset
open BigOperators

def f (n : ℕ) : ℕ :=
  Finset.sum (Finset.Ico 1 (n + 1)) (λ a =>
    Finset.card (Finset.filter (λ b => 2 * b ≤ n - a ∧ 2 * (a + b) > n) (Finset.Ico a (n + 1))))

theorem inmo_2000_6 : (f 1999 > f 1996) ∧ (f 2000 = f 1997) := by sorry
