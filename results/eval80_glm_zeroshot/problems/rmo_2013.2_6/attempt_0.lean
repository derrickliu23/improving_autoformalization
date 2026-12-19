import Mathlib

def T (n : ℕ) : ℕ := 
  let objects : Finset ℕ := Finset.Icc 1 n
  (Finset.filter (fun (L, R) : Finset ℕ × Finset ℕ => 
    L ∩ R = ∅ ∧ L.sum (fun x => x) = R.sum (fun x => x)) 
    (objects.powerset ×ˢ objects.powerset)).card

theorem rmo_2013_2_6 : T 100 > T 99 := by sorry
