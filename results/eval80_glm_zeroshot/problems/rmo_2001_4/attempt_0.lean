import Mathlib

open Function

theorem rmo_2001_4 (n : ℕ) (hn : Odd n)
    (A : Fin n → Fin n → Fin n)
    (hsymm : ∀ i j, A i j = A j i)
    (hrow : ∀ i, Bijective (A i)) :
    Bijective (fun i => A i i) :=
by sorry
