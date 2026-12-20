import Mathlib

/-- The number of ways to tile a 1×n board with 1×1 red tiles, 1×1 green tiles,
    and 1×2 blue dominoes. Satisfies t(0)=1, t(1)=2, t(n+2) = 2*t(n+1) + t(n). -/
def tilingCount : ℕ → ℕ
  | 0 => 1
  | 1 => 2
  | (n + 2) => 2 * tilingCount (n + 1) + tilingCount n

theorem inmo_2018_2 : ∀ n : ℕ, tilingCount n ∣ tilingCount (2 * n + 1) := by
  sorry
