import Mathlib

open Nat

theorem rmo_2013_5_5 (a1 b1 c1 : ℕ) : 
  let a2 := gcd b1 c1
  let b2 := gcd c1 a1
  let c2 := gcd a1 b1
  let a3 := lcm b2 c2
  let b3 := lcm c2 a2
  let c3 := lcm a2 b2
  gcd b3 c3 = a2 := by sorry
