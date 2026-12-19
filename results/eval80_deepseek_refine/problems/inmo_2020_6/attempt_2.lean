import Mathlib

open Finset

/-- A stromino is a 3 × 1 rectangle placed either horizontally or vertically on a 5 × 5 board.
    This predicate defines when a finset of three squares forms a stromino. -/
def IsStromino (t : Finset (Fin 5 × Fin 5)) : Prop :=
  t.card = 3 ∧
  ((∃ r : Fin 5, ∃ c : Fin 5, ∃ hle : (c : ℕ) ≤ 2,
      let c1 : Fin 5 := ⟨(c : ℕ) + 1, by
        have hc_val : (c : ℕ) < 5 := c.2
        omega⟩
      let c2 : Fin 5 := ⟨(c : ℕ) + 2, by
        have hc_val : (c : ℕ) < 5 := c.2
        omega⟩
      t = {(r, c), (r, c1), (r, c2)}) ∨
   (∃ c : Fin 5, ∃ r : Fin 5, ∃ hle : (r : ℕ) ≤ 2,
      let r1 : Fin 5 := ⟨(r : ℕ) + 1, by
        have hr_val : (r : ℕ) < 5 := r.2
        omega⟩
      let r2 : Fin 5 := ⟨(r : ℕ) + 2, by
        have hr_val : (r : ℕ) < 5 := r.2
        omega⟩
      t = {(r, c), (r1, c), (r2, c)}))

/-- It is impossible to cover a 5 × 5 board with 16 strominos such that every square is covered
    by either one or two strominos. -/
theorem inmo_2020_6 : ¬ ∃ (S : Finset (Finset (Fin 5 × Fin 5))),
    #S = 16 ∧
    (∀ t ∈ S, IsStromino t) ∧
    (∀ p : Fin 5 × Fin 5, ∃ t ∈ S, p ∈ t) ∧
    (∀ p : Fin 5 × Fin 5, 1 ≤ (S.filter (fun t => p ∈ t)).card ∧ (S.filter (fun t => p ∈ t)).card ≤ 2) := by
  sorry
