import Mathlib

-- P(n): the largest prime not exceeding n
noncomputable def rmo2014_P (n : ℕ) : ℕ :=
  (Finset.filter Nat.Prime (Finset.range (n + 1))).sup id

-- N(n): the next prime larger than P(n)
noncomputable def rmo2014_N (n : ℕ) : ℕ :=
  sInf {q : ℕ | Nat.Prime q ∧ rmo2014_P n < q}

theorem rmo_2014_2_4 (n : ℕ) (hn : 1 < n) (hn1 : Nat.Prime (n + 1)) :
    ∑ k ∈ Finset.Icc 2 n, (1 : ℚ) / ((rmo2014_P k : ℚ) * (rmo2014_N k : ℚ)) =
    ((n : ℚ) - 1) / (2 * (n : ℚ) + 2) := by
  sorry
