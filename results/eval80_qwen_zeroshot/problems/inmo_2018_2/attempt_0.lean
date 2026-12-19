import Mathlib

open Nat

def TileFunc (n : ℕ) : ℕ :=
  if n = 0 then 1
  else if n = 1 then 2
  else TileFunc (n - 1) + TileFunc (n - 1) + TileFunc (n - 2)

-- Explanation of definition:
-- We define t_n recursively:
-- - Base case: t_0 = 1 (one way to tile zero length)
-- - t_1: two 1x1 tiles (red, green) → t_1 = 2
-- - For n ≥ 2: 
--   - Place a red tile: t_{n-1} ways
--   - Place a green tile: t_{n-1} ways
--   - Place a blue domino (1x2): t_{n-2} ways
-- So t_n = 2 * t_{n-1} + t_{n-2} for n ≥ 2.

-- But note: above definition is not well-founded due to duplication in conditionals.
-- Let's correctly define the recurrence.

def t : ℕ → ℕ
  | 0 => 1
  | 1 => 2
  | n + 2 => 2 * t (n + 1) + t n

theorem inmo_2018_2 : ∀ n : ℕ, (t n) ∣ (t (2 * n + 1)) := by sorry
