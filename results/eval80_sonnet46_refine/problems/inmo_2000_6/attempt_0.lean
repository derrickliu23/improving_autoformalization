import Mathlib

open Finset

def triangleCount (n : ℕ) : ℕ :=
  #{t ∈ (Finset.range (n + 1)) ×ˢ ((Finset.range (n + 1)) ×ˢ (Finset.range (n + 1))) |
    0 < t.1 ∧ t.1 ≤ t.2.1 ∧ t.2.1 ≤ t.2.2 ∧
    t.1 + t.2.1 + t.2.2 = n ∧ t.1 + t.2.1 > t.2.2}

theorem inmo_2000_6 :
    triangleCount 1999 > triangleCount 1996 ∧
    triangleCount 2000 = triangleCount 1997 := by
  sorry
