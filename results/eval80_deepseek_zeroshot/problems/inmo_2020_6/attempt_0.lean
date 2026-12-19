import Mathlib
open Finset

def all_strominos : Finset (Finset (Fin 5 × Fin 5)) :=
  let horiz : Finset (Finset (Fin 5 × Fin 5)) :=
    (univ : Finset (Fin 5 × Fin 3)).image fun ⟨i, j⟩ =>
      let j0 : Fin 5 := j.castLT (by decide)
      {(i, j0), (i, j0.succ), (i, j0.succ.succ)}
  let vert : Finset (Finset (Fin 5 × Fin 5)) :=
    (univ : Finset (Fin 3 × Fin 5)).image fun ⟨i, j⟩ =>
      let i0 : Fin 5 := i.castLT (by decide)
      {(i0, j), (i0.succ, j), (i0.succ.succ, j)}
  horiz ∪ vert

theorem inmo_2020_6 : ¬ ∃ (S : Multiset (Finset (Fin 5 × Fin 5))),
    S.card = 16 ∧
    (∀ s ∈ S, s ∈ all_strominos) ∧
    (∀ p : Fin 5 × Fin 5, 1 ≤ (S.filter (fun s => p ∈ s)).card ∧ (S.filter (fun s => p ∈ s)).card ≤ 2) := by
  sorry
