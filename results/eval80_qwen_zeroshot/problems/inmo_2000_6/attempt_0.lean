import Mathlib

def numTriangles (n : ℕ) : ℕ :=
  (Finset.filter (fun ⟨a, b, c⟩ => a ≤ b ∧ b ≤ c ∧ a + b > c ∧ a + b + c = n)
    (Finset.univ.prod Finset.univ.prod Finset.univ)).card

theorem inmo_2000_6 : numTriangles 1999 > numTriangles 1996 ∧ numTriangles 2000 = numTriangles 1997 :=
  by sorry
