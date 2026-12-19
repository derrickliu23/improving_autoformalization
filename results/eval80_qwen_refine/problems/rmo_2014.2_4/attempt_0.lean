import Mathlib

open scoped Nat Finset

def P (n : ℕ) : ℕ := Nat.prevPrime (n + 1)
def N (n : ℕ) : ℕ := Nat.nextPrime n

theorem rmo_2014_2_4 (n : ℕ) (hn : 1 < n) (h_prime : Nat.Prime (n + 1)) :
    ∑ k ∈ Finset.Icc 2 n, 1 / (P k * N k : ℚ) = (n - 1) / (2 * n + 2) := by
  sorry
