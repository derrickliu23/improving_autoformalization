import Mathlib

theorem rmo_2001_4 (n : ℕ) (hn : Odd n)
    (a : Fin n → Fin n → Fin n)
    (hrow : ∀ i : Fin n, Function.Bijective (a i))
    (hsym : ∀ i j : Fin n, a i j = a j i) :
    Function.Bijective (fun i : Fin n => a i i) := by sorry
