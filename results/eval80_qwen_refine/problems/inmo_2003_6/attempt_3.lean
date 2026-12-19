import Mathlib

open Finset

/-- A nine-digit ticket using digits 1,2,3 is represented as a function from `Fin 9` to `ZMod 3`,
  where 0 represents digit 1, 1 represents digit 2, and 2 represents digit 3. -/
def Ticket := Fin 9 → ZMod 3

/-- The ticket with number 122222222: the first digit is 1 (0 in ZMod 3), the rest are 2 (1 in ZMod 3). -/
def ticket_122222222 : Ticket := fun i => if i = 0 then 0 else 1

/-- The ticket with number 222222222: all digits are 2, represented as 1 in `ZMod 3`. -/
def ticket_222222222 : Ticket := fun _ => 1

/-- The ticket with number 123123123: digits repeat cyclically 1,2,3, so at position i, the digit is (i mod 3) + 1,
  represented as (i.val % 3) cast to `ZMod 3`. The coercion from `Nat` to `ZMod 3` is handled automatically. -/
def ticket_123123123 : Ticket := fun i => i.val % 3

/-- The colouring function assigns a colour to each ticket. Two tickets that differ in all nine positions
  must receive different colours. Given that the ticket 122222222 is red and 222222222 is green,
  the ticket 123123123 must be red. -/
theorem inmo_2003_6 :
    ∀ {C : Type} (red green : C) (c : Ticket → C),
      (∀ (f g : Ticket), (∀ i : Fin 9, f i ≠ g i) → c f ≠ c g) →
      c ticket_122222222 = red →
      c ticket_222222222 = green →
      c ticket_123123123 = red := by
  sorry
