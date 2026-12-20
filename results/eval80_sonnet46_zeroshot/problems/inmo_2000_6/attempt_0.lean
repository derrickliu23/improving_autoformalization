import Mathlib

/-- The number of non-congruent integer-sided triangles with perimeter n -/
def triangleCount (n : ℕ) : ℕ :=
  (((Finset.Icc 1 n) ×ˢ ((Finset.Icc 1 n) ×ˢ (Finset.Icc 1 n))).filter
    (fun p : ℕ × ℕ × ℕ =>
      p.1 ≤ p.2.1 ∧ p.2.1 ≤ p.2.2 ∧ p.1 + p.2.1 > p.2.2 ∧ p.1 + p.2.1 + p.2.2 = n)).card

theorem inmo_2000_6 : triangleCount 1999 > triangleCount 1996 ∧ triangleCount 2000 = triangleCount 1997 := by sorry
