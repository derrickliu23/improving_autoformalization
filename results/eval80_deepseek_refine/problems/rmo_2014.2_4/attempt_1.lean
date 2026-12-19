import Mathlib

open Finset

open Classical

noncomputable def P (k : ℕ) : ℕ :=
  if hk : 2 ≤ k then
    (Nat.primesBelow (k + 1)).max' (by
      refine ⟨2, ?_⟩
      rw [Nat.mem_primesBelow]
      exact ⟨by linarith, Nat.prime_two⟩)
  else 0

noncomputable def nextPrime (n : ℕ) : ℕ :=
  have h : ∃ p, Nat.Prime p ∧ p > n := by
    rcases Nat.exists_infinite_primes (n + 1) with ⟨p, hp, hprime⟩
    exact ⟨p, hprime, by omega⟩
  Nat.find h

noncomputable def N (k : ℕ) : ℕ := nextPrime (P k)

theorem rmo_2014_2_4 (n : ℕ) (h : 1 < n) (hprime : Nat.Prime (n + 1)) :
    (∑ k ∈ Icc 2 n, (1 : ℚ) / ((P k : ℚ) * (N k : ℚ))) = (n - 1 : ℚ) / (2 * (n + 1)) := by
  sorry
