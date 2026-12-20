import Mathlib

open Finset

-- A horizontal stromino: row i, columns j, j+1, j+2 (j ∈ {0,1,2})
def hStromino (i : Fin 5) (j : Fin 3) : Finset (Fin 5 × Fin 5) :=
  {(i, ⟨j.val, by omega⟩), (i, ⟨j.val + 1, by omega⟩), (i, ⟨j.val + 2, by omega⟩)}

-- A vertical stromino: rows i, i+1, i+2 (i ∈ {0,1,2}), column j
def vStromino (i : Fin 3) (j : Fin 5) : Finset (Fin 5 × Fin 5) :=
  {(⟨i.val, by omega⟩, j), (⟨i.val + 1, by omega⟩, j), (⟨i.val + 2, by omega⟩, j)}

-- A valid stromino is either horizontal or vertical
def IsStromino (s : Finset (Fin 5 × Fin 5)) : Prop :=
  (∃ i : Fin 5, ∃ j : Fin 3, s = hStromino i j) ∨
  (∃ i : Fin 3, ∃ j : Fin 5, s = vStromino i j)

-- The 5×5 board cannot be covered by 16 strominos with each square covered 1 or 2 times
theorem inmo_2020_6 : ¬ ∃ (place : Fin 16 → Finset (Fin 5 × Fin 5)),
    (∀ k, IsStromino (place k)) ∧
    (∀ c : Fin 5 × Fin 5,
      (univ.filter (fun k : Fin 16 => c ∈ place k)).card = 1 ∨
      (univ.filter (fun k : Fin 16 => c ∈ place k)).card = 2) := by
  sorry
