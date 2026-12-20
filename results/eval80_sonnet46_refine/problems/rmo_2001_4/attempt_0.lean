import Mathlib

theorem rmo_2001_4 (n : ℕ) (hn : Odd n) (a : Fin n → Fin n → ℕ)
    (hrow : ∀ i : Fin n, (Finset.univ : Finset (Fin n)).image (a i) = Finset.Icc 1 n)
    (hsym : ∀ i j : Fin n, a i j = a j i) :
    (Finset.univ : Finset (Fin n)).image (fun i => a i i) = Finset.Icc 1 n := by sorry
