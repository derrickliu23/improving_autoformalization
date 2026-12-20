import Mathlib

noncomputable def largestPrimeLe (n : ℕ) : ℕ := sSup {p : ℕ | p.Prime ∧ p ≤ n}

noncomputable def nextPrimeGt (n : ℕ) : ℕ := sInf {p : ℕ | p.Prime ∧ largestPrimeLe n < p}

theorem rmo_2014_2_4 (n : ℕ) (hn : 1 < n) (hn1 : Nat.Prime (n + 1)) :
    ∑ k ∈ Finset.Icc 2 n, (1 : ℚ) / ((largestPrimeLe k : ℚ) * (nextPrimeGt k : ℚ)) =
    ((n : ℚ) - 1) / (2 * (n : ℚ) + 2) := by sorry
