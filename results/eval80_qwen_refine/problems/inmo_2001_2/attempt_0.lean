import Mathlib

open scoped Nat Finset

theorem inmo_2001_2 := Set.Infinite {(x, y, z) : ℤ × ℤ × ℤ | x ^ 2 + y ^ 2 + z ^ 2 = (x - y) * (y - z) * (z - x)} := by sorry
