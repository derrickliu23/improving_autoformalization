import Mathlib

theorem rmo_2016_1_6 (A D : ℕ) (hA : 0 < A) (hD : 0 < D) :
    let a := fun n => A + n * D
    ∃ (l : ℕ → ℕ) (q : ℕ), StrictMono l ∧ 1 < q ∧ ∀ n, a (l (n + 1)) = a (l n) * q :=
  by sorry
