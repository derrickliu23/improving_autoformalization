import Mathlib

open Finset

def hasBlock15 (n : ℕ) : Prop :=
  ∃ k : ℕ, (n / 10^k) % 10 = 5 ∧ (n / 10^(k+1)) % 10 = 1

theorem rmo_2005_4 :
    (filter (fun n => 15 ∣ n ∧ hasBlock15 n) (Ico 10000 100000)).card = 479 := by sorry
