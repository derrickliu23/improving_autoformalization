import Mathlib

open scoped Nat Finset

-- P n is the largest prime not exceeding n.
-- For n < 2, the set is empty, so we handle that case (returning 0 matches the problem structure since P(n) is usually called for n >= 2).
def P (n : ℕ) : ℕ :=
  if 2 ≤ n then
    (Finset.filter Nat.Prime (Finset.Icc 2 n)).max' (by
      -- Proof that the filtered finset is non-empty (contains 2)
      simp only [Finset.mem_filter, Finset.mem_Icc, Nat.prime_two, and_true]
      exact ⟨le_refl 2, by omega⟩)
  else 0

-- N n is the next prime strictly larger than P n.
-- We use sInf (greatest lower bound / infimum) which returns the minimum of a non-empty set of naturals bounded below.
def N (n : ℕ) : ℕ :=
  sInf { q : ℕ | Nat.Prime q ∧ q > P n }

theorem rmo_2014_2_4 (n : ℕ) (hn1 : 1 < n) (hn : Prime (n + 1)) :
    ∑ k ∈ Finset.Icc 2 n, (1 : ℚ) / (P k * N k) = (n - 1) / (2 * n + 2) := by
  sorry
