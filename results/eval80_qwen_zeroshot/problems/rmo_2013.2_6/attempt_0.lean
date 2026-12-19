import Mathlib

/-- Represents the number of ways to partition the set {1, 2, ..., n} into two subsets with equal sum. -/
def T (n : ℕ) : ℕ :=
  Nat.card { s : Finset (Finset.range (n + 1)) // s.sum id = (Finset.range (n + 1)).sum id / 2 ∧ s ∪ (Finset.range (n + 1) \ s) = Finset.range (n + 1) ∧ s ∩ (Finset.range (n + 1) \ s) = ∅ }

theorem rmo_2013_2_6 : T 100 > T 99 := by sorry
