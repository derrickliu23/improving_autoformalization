import Mathlib

def hasNonIncreasingDigits6 (n : ℕ) : Prop :=
  100000 ≤ n ∧ n ≤ 999999 ∧
  n / 100000 ≥ (n / 10000) % 10 ∧
  (n / 10000) % 10 ≥ (n / 1000) % 10 ∧
  (n / 1000) % 10 ≥ (n / 100) % 10 ∧
  (n / 100) % 10 ≥ (n / 10) % 10 ∧
  (n / 10) % 10 ≥ n % 10

instance : DecidablePred hasNonIncreasingDigits6 := fun n => by
  unfold hasNonIncreasingDigits6
  infer_instance

theorem inmo_2005_4 :
    (Finset.filter (fun n => hasNonIncreasingDigits6 n) (Finset.range 864110)).card = 2004 ∧
    hasNonIncreasingDigits6 864110 := by sorry
