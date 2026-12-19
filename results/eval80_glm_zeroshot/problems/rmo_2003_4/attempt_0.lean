import Mathlib

open Finset

def validTriples : Finset (ℕ × ℕ × ℕ) :=
  (Iic 100) ×ˢ ((Iic 100) ×ˢ (Iic 100)) |>.filter
    fun ⟨x, ⟨y, z⟩⟩ => x ≤ y ∧ y ≤ z ∧ x + y + z ≤ 100

theorem rmo_2003_4 : validTriples.card = 30787 := by sorry
