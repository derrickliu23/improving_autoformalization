import Mathlib
import Mathlib.Data.Real.Basic

-- We formalize the problem using first principles and the given constraints.
-- We define what it means for a number to be prime, and then express the conditions.

/-- A natural number n is prime if it is greater than 1 and all d dividing n are 1 or n. -/
def IsPrime (n : Nat) : Prop :=
  n > 1 ∧ ∀ d : Nat, d ∣ n → d = 1 ∨ d = n

/-- A sorted list of 4 primes with difference 8 between last and first. -/
def IsPrimeQuadruplet (p₁ p₂ p₃ p₄ : Nat) : Prop :=
  p₁ < p₂ ∧ p₂ < p₃ ∧ p₃ < p₄ ∧
  IsPrime p₁ ∧ IsPrime p₂ ∧ IsPrime p₃ ∧ IsPrime p₄ ∧
  p₄ - p₁ = 8

theorem inmo_2012_2 (p₁ p₂ p₃ p₄ q₁ q₂ q₃ q₄ : Nat) :
  IsPrimeQuadruplet p₁ p₂ p₃ p₄ →
  IsPrimeQuadruplet q₁ q₂ q₃ q₄ →
  p₁ > 5 →
  q₁ > 5 →
  30 ∣ (p₁ - q₁) := by sorry
