import Mathlib

inductive Color : Type where
  | red : Color
  | blue : Color
  | green : Color

def Ticket := Fin 9 → Fin 3

def differInAll (t1 t2 : Ticket) : Prop :=
  ∀ i : Fin 9, t1 i ≠ t2 i

-- Encoding: digit k maps to (k-1 : Fin 3), so 1→0, 2→1, 3→2
def t122222222 : Ticket := ![0, 1, 1, 1, 1, 1, 1, 1, 1]
def t222222222 : Ticket := ![1, 1, 1, 1, 1, 1, 1, 1, 1]
def t123123123 : Ticket := ![0, 1, 2, 0, 1, 2, 0, 1, 2]

theorem inmo_2003_6
    (color : Ticket → Color)
    (h_diff : ∀ t1 t2 : Ticket, differInAll t1 t2 → color t1 ≠ color t2)
    (h1 : color t122222222 = Color.red)
    (h2 : color t222222222 = Color.green) :
    color t123123123 = Color.red := by sorry
