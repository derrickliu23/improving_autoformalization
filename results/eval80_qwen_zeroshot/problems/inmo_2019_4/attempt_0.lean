import Mathlib
import Mathlib.NumberTheory.Prime

open Nat

theorem inmo_2019_4 : ∀ {n M : ℕ} (hn : n ≥ 1) (hM : M > n ^ (n - 1)),
    ∃ (ps : Fin n → ℕ), (∀ i, Prime (ps i)) ∧ (∀ i, ps i ∣ M + (i + 1)) ∧ (Set.InjOn ps Set.univ) :=
  by sorry
