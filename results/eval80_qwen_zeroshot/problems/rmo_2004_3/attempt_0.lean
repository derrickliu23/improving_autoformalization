import Mathlib

open Classical NumberTheory

theorem rmo_2004_3 : ∀ (m : ℤ), Odd m → ∀ (n : ℕ), let αβ := rootsOfUnityOrQuadratic 2 (1 : ℂ) m (-1 : ℂ) in
  let λ : ℕ → ℂ := fun n => (αβ.1 ^ n) + (αβ.2 ^ n) in
  (∀ n, λ n ∈ ℤ) ∧ ∀ n, Nat.gcd (Int.toNat (λ n).intCast) (Int.toNat (λ (n + 1)).intCast) = 1 := by sorry
