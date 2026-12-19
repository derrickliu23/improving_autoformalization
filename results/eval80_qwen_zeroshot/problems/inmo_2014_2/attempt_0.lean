import Mathlib

theorem inmo_2014_2 : ∀ (n : ℕ), Even (Sum.elim (fun k : Fin n.succ.succ => if k = 0 then 0 else n / k.val) + Nat.sqrt n) := by sorry
