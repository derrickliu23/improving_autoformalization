import Mathlib

theorem rmo_2013_5_5 (a1 b1 c1 : ℕ) : 
    let a2 := Nat.gcd b1 c1; 
    let b2 := Nat.gcd c1 a1; 
    let c2 := Nat.gcd a1 b1;
    let a3 := Nat.lcm b2 c2; 
    let b3 := Nat.lcm c2 a2; 
    let c3 := Nat.lcm a2 b2;
    Nat.gcd b3 c3 = a2 := by
  sorry
