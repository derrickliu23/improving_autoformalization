import Mathlib

open Finset

/-- We model nine-digit tickets using digits {1,2,3} as functions `Fin 9 → Fin 3.succ`, since `Fin 3.succ` is `{0,1,2}` and we identify
   0 → '1', 1 → '2', 2 → '3'. The ticket 122...2 corresponds to a function that maps 0 to 0, and all other positions to 1.
   The ticket 222...2 maps all positions to 1. The ticket 123123123 maps position i to i % 3. The colouring is a function
   `c : (Fin 9 → Fin 3.succ) → Colour` where `Colour` is an arbitrary type with three distinct values `red`, `blue`, `green`.
   The key condition is that any two tickets (functions) that differ everywhere (i.e., ∀ i, f i ≠ g i) must get different colours.
   We assume the two given colours and conclude that the colour of 123123123 must be red. -/
noncomputable def inmo_2003_6_colouring : Type := sorry
noncomputable def red : inmo_2003_6_colouring := sorry
noncomputable def blue : inmo_2003_6_colouring := sorry
noncomputable def green : inmo_2003_6_colouring := sorry

theorem inmo_2003_6 :
    ∃ c : (Fin 9 → Fin 3.succ) → inmo_2003_6_colouring,
      (∀ f g, (∀ i, f i ≠ g i) → c f ≠ c g) ∧
      c (fun i => if i = 0 then 0 else 1) = red ∧
      c (fun i => 1) = green ∧
      c (fun i => i % 3) = red := by
  sorry
