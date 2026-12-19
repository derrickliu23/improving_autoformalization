import Mathlib

open Nat

def P (n : Nat) : Nat := (Nat.primes.leSet n).max (Nat.prime_one_lt_n_iff.1 (ne_of_gt (Nat.one_lt_of_succ_lt_succ (zero_lt_one' Nat)))).2

def N (n : Nat) : Nat := (Nat.primes.gtSet (P n)).min (Nat.exists_prime_gt (P n))

theorem rmo_2014_2_4 : ∀ {n : Nat}, n > 1 → Prime (n + 1) → (∑ k in Finset.range (n + 1) \ Finset.range 2, 1 / (P k * N k)) = (n - 1) / (2 * n + 2) := by sorry
