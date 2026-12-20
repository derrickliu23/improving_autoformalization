import Mathlib

inductive TicketColor where
  | red : TicketColor
  | blue : TicketColor
  | green : TicketColor

theorem inmo_2003_6 :
    ∀ c : (Fin 9 → Fin 3) → TicketColor,
    (∀ a b : Fin 9 → Fin 3, (∀ i : Fin 9, a i ≠ b i) → c a ≠ c b) →
    c (![0, 1, 1, 1, 1, 1, 1, 1, 1] : Fin 9 → Fin 3) = TicketColor.red →
    c (![1, 1, 1, 1, 1, 1, 1, 1, 1] : Fin 9 → Fin 3) = TicketColor.green →
    c (![0, 1, 2, 0, 1, 2, 0, 1, 2] : Fin 9 → Fin 3) = TicketColor.red := by
  sorry
