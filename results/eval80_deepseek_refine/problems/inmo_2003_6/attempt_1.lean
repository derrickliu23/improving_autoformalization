import Mathlib

open Finset

-- Define the three colors
inductive Color : Type
  | red
  | blue
  | green

-- Digits are 1,2,3; represent as Fin 3 where 0↔1, 1↔2, 2↔3
abbrev Digit : Type := Fin 3

-- A ticket is a 9‑digit sequence (Fin 9 → Digit)
abbrev Ticket : Type := Fin 9 → Digit

-- Specific tickets
def ticket122222222 : Ticket :=
  fun i => if i = 0 then (0 : Digit) else (1 : Digit)

def ticket222222222 : Ticket :=
  fun _ => (1 : Digit)

def ticket123123123 : Ticket :=
  fun i =>
    let r := i.val % 3
    if r = 0 then (0 : Digit)
    else if r = 1 then (1 : Digit)
    else (2 : Digit)

-- The coloring condition: if two tickets differ in all nine positions, they have different colors
def coloring_condition (C : Ticket → Color) : Prop :=
  ∀ (t₁ t₂ : Ticket), (∀ i : Fin 9, t₁ i ≠ t₂ i) → C t₁ ≠ C t₂

theorem inmo_2003_6 :
    ∀ (C : Ticket → Color),
      coloring_condition C →
      C ticket122222222 = Color.red →
      C ticket222222222 = Color.green →
      C ticket123123123 = Color.red := by
  sorry
