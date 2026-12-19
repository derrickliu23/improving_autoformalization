import Mathlib

open Finset

noncomputable def P (k : ℕ) : ℕ :=
  if hk : 2 ≤ k then
    (Nat.primesBelow (k + 1)).max' (by
      refine ⟨2, ?_⟩
      rw [Nat.mem_primesBelow]
      exact ⟨Nat.prime_two, by omega⟩)
  else 0

def N (k : ℕ) : ℕ := Nat.nextPrime (P k + 1)

theorem rmo_2014_2_4 (n : ℕ) (h : 1 < n) (hprime : Nat.Prime (n + 1)) :
    (∑ k ∈ Icc 2 n, (1 : ℚ) / ((P k : ℚ) * (N k : ℚ))) = (n - 1 : ℚ) / (2 * (n + 1)) := by
  sorry
