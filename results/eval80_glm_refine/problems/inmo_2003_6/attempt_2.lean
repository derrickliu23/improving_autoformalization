import Mathlib

inductive Color | red | blue | green

-- A ticket is a sequence of 9 digits. We use Fin 3 to represent the digits {1, 2, 3}
-- mapping 0 -> 1, 1 -> 2, 2 -> 3. Index 0 corresponds to the first (leftmost) digit.
abbrev Ticket := Fin 9 → Fin 3

-- Two tickets differ in all nine places if they differ at every index.
def differEverywhere (x y : Ticket) : Prop := ∀ i, x i ≠ y i

-- The ticket 122222222: digit 1 at the first position, digit 2 elsewhere.
def n1 : Ticket := fun i => if i = 0 then 0 else 1

-- The ticket 222222222: digit 2 at all positions.
def n2 : Ticket := fun _ => 1

-- The ticket 123123123: digits cycle 1, 2, 3.
-- We explicitly construct the Fin 3 element with a proof that the value is valid.
def n3 : Ticket := fun i => ⟨i.val % 3, Nat.mod_lt _ (by decide)⟩

theorem inmo_2003_6 (C : Ticket → Color)
    (h_valid : ∀ x y, differEverywhere x y → C x ≠ C y)
    (h_n1 : C n1 = Color.red)
    (h_n2 : C n2 = Color.green) :
    C n3 = Color.red := by
  sorry
