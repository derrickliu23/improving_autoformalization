import Mathlib
open Polynomial

def IsPolyIn (p : Polynomial ℤ) (n : ℕ) : Prop :=
  ∃ q : Polynomial ℤ, p = q.comp (X ^ n)

theorem inmo_2008_6 :
  ∀ P : Polynomial ℤ, ∃ Q R : Polynomial ℤ,
    IsPolyIn (P * Q) 2 ∧ IsPolyIn (P * R) 3 :=
by sorry
