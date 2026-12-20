import Mathlib

theorem inmo_2001_2 :
    Set.Infinite {p : ℤ × ℤ × ℤ |
      p.1 ^ 2 + p.2.1 ^ 2 + p.2.2 ^ 2 =
        (p.1 - p.2.1) * (p.2.1 - p.2.2) * (p.2.2 - p.1)} := by
  sorry
