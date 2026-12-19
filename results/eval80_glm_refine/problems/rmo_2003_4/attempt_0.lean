import Mathlib

open Finset

theorem rmo_2003_4 :
    #{t ∈ range 101 ×ˢ (range 101 ×ˢ range 101) | t.1 ≤ t.2.1 ∧ t.2.1 ≤ t.2.2 ∧ t.1 + t.2.1 + t.2.2 ≤ 100} = 30787 := by
  sorry
