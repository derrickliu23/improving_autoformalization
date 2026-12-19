import Mathlib

inductive Color where
  | red | blue | green

def ticket1 : Fin 9 → Fin 3 :=
  fun i => if i = 0 then 0 else 1

def ticket2 : Fin 9 → Fin 3 :=
  fun _ => 1

def ticket3 : Fin 9 → Fin 3 :=
  fun i =>
    match i with
    | 0 => 0
    | 1 => 1
    | 2 => 2
    | 3 => 0
    | 4 => 1
    | 5 => 2
    | 6 => 0
    | 7 => 1
    | 8 => 2

theorem inmo_2003_6 (color : (Fin 9 → Fin 3) → Color)
    (h_cond : ∀ (x y : Fin 9 → Fin 3), (∀ i, x i ≠ y i) → color x ≠ color y)
    (h1 : color ticket1 = Color.red)
    (h2 : color ticket2 = Color.green) : color ticket3 = Color.red := by
  sorry
