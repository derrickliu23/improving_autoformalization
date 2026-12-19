import Mathlib

open scoped Nat Finset

noncomputable def P (n : ℕ) : ℕ := (Finset.filter Nat.Prime (Finset.Icc 1 n)).max' (by sorry)
noncomputable def N (n : ℕ) : ℕ := (Finset.filter Nat.Prime (Finset.Icc (n + 1) (2 * n + 2))).min' (by sorry)

theorem rmo_2014_2_4 (n : ℕ) (hn : 1 < n) (h_prime : Nat.Prime (n + 1)) :
    ∑ k ∈ Finset.Icc 2 n, 1 / (P k * N k : ℚ) = (n - 1) / (2 * n + 2) := by
  sorry
