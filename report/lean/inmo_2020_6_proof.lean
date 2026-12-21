import Mathlib

open Finset

def isHorizontalStromino (i j : Fin 5) : Finset (Fin 5 × Fin 5) :=
  if h : j + 1 < 5 ∧ j + 2 < 5 then
    {(i, j), (i, j+1), (i, j+2)}
  else
    ∅

def isVerticalStromino (i j : Fin 5) : Finset (Fin 5 × Fin 5) :=
  if h : i + 1 < 5 ∧ i + 2 < 5 then
    {(i, j), (i+1, j), (i+2, j)}
  else
    ∅

def isValidStromino (s : Finset (Fin 5 × Fin 5)) : Prop :=
  ∃ i j, s = isHorizontalStromino i j ∨ s = isVerticalStromino i j

theorem inmo_2020_6 : ¬ ∃ (placement : Fin 16 → Finset (Fin 5 × Fin 5)),
    (∀ k, isValidStromino (placement k)) ∧
    (∀ sq : Fin 5 × Fin 5, 1 ≤ #{k ∈ univ | sq ∈ placement k} ∧ #{k ∈ univ | sq ∈ placement k} ≤ 2) := by
  rintro ⟨p, hv, hc⟩
  have key : ∀ i j : Fin 5, isHorizontalStromino i j = ∅ ∧ isVerticalStromino i j = ∅ := by decide
  have hE : ∀ k, p k = ∅ := by
    intro k
    obtain ⟨i, j, h⟩ := hv k
    rcases h with h | h
    · rw [h]; exact (key i j).1
    · rw [h]; exact (key i j).2
  have h1 := (hc (0, 0)).1
  simp [hE] at h1
