import Mathlib

inductive Color where
  | red | green | blue

abbrev Ticket := Fin 9 → Fin 3

def differ_all (t1 t2 : Ticket) : Prop := ∀ i, t1 i ≠ t2 i

def t122 : Ticket := ![0, 1, 1, 1, 1, 1, 1, 1, 1]
def t222 : Ticket := ![1, 1, 1, 1, 1, 1, 1, 1, 1]
def t123 : Ticket := ![0, 1, 2, 0, 1, 2, 0, 1, 2]

theorem inmo_2003_6
    (coloring : Ticket → Color)
    (h_valid : ∀ t1 t2, differ_all t1 t2 → coloring t1 ≠ coloring t2)
    (h1 : coloring t122 = Color.red)
    (h2 : coloring t222 = Color.green) :
    coloring t123 = Color.red := by
  sorry
