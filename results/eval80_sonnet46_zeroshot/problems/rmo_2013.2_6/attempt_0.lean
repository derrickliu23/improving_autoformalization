import Mathlib

def T (n : ℕ) : ℕ :=
  ((Finset.Icc 1 n).powerset.filter (fun s => s.sum id = n * (n + 1) / 4)).card

theorem rmo_2013_2_6 : T 100 > T 99 := by sorry
