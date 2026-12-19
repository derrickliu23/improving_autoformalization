import Mathlib

theorem rmo_2015_5_2 :
    Finset.card (Finset.Ico 100 1000 |>.filter fun n =>
      let d1 := n / 100
      let d2 := (n / 10) % 10
      let d3 := n % 10
      [d1, d2, d3].count 5 ≥ 1 ∧ [d1, d2, d3].count 3 ≤ 1) = 249 := by sorry
