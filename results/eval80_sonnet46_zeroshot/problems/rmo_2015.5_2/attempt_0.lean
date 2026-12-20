import Mathlib

theorem rmo_2015_5_2 :
    (Finset.filter (fun n : ℕ =>
      (n / 100 = 5 ∨ (n / 10) % 10 = 5 ∨ n % 10 = 5) ∧
      ((if n / 100 = 3 then 1 else 0) +
       (if (n / 10) % 10 = 3 then 1 else 0) +
       (if n % 10 = 3 then 1 else 0) ≤ 1))
      (Finset.Icc 100 999)).card = 249 := by sorry
