import Mathlib
open BigOperators

theorem rmo_2001_7 :
    (401 : ℤ) ∣ ((∏ i in Finset.range 200, (2*(i+1) : ℤ)) - (∏ i in Finset.range 200, (2*i+1 : ℤ))) :=
  by sorry
