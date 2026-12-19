import Mathlib

theorem rmo_2001_4 (n : ℕ) [NeZero n] (hn : Odd n)
    (A : Fin n → Fin n → Fin n)
    (h_rows : ∀ i, Function.Bijective (A i))
    (h_symm : ∀ i j, A i j = A j i) :
    Function.Bijective (fun i => A i i) := by
  sorry
