import Mathlib

theorem rmo_2005_4 :
  ((Finset.Icc 10000 99999).filter (fun n : ℕ =>
    ((n / 10000 = 1 ∧ n / 1000 % 10 = 5) ∨
     (n / 1000 % 10 = 1 ∧ n / 100 % 10 = 5) ∨
     (n / 100 % 10 = 1 ∧ n / 10 % 10 = 5) ∨
     (n / 10 % 10 = 1 ∧ n % 10 = 5)) ∧
    15 ∣ n)).card = 479 := by sorry
