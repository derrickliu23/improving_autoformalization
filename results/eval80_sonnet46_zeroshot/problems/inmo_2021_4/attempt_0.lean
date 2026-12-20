import Mathlib

-- Two positions have consecutive values under arrangement arr
def cardConsecutive (arr : Equiv.Perm (Fin 52)) (i j : Fin 52) : Prop :=
  (arr i).val + 1 = (arr j).val ∨ (arr j).val + 1 = (arr i).val

-- An adaptive query strategy: either make a final guess, or ask about a pair
-- and branch based on the yes/no answer
inductive DetectiveStrategy : Type where
  | guess : Fin 52 → Fin 52 → DetectiveStrategy
  | ask   : Fin 52 → Fin 52 → DetectiveStrategy → DetectiveStrategy → DetectiveStrategy

-- Maximum number of questions asked along any branch
def strategyDepth : DetectiveStrategy → ℕ
  | .guess _ _       => 0
  | .ask _ _ s₁ s₂  => 1 + max (strategyDepth s₁) (strategyDepth s₂)

-- The final guess produced by the strategy given a concrete arrangement
noncomputable def strategyPlay (arr : Equiv.Perm (Fin 52)) :
    DetectiveStrategy → Fin 52 × Fin 52
  | .guess i j      => (i, j)
  | .ask i j s₁ s₂ =>
      if cardConsecutive arr i j then strategyPlay arr s₁ else strategyPlay arr s₂

-- A strategy guarantees a win if the final guess is always a consecutive pair
def isWinningStrategy (s : DetectiveStrategy) : Prop :=
  ∀ arr : Equiv.Perm (Fin 52),
    cardConsecutive arr (strategyPlay arr s).1 (strategyPlay arr s).2

-- The Detective can guarantee a win with at most n questions
-- if and only if n ≥ 50
theorem inmo_2021_4 (n : ℕ) :
    (∃ s : DetectiveStrategy, strategyDepth s ≤ n ∧ isWinningStrategy s) ↔ 50 ≤ n := by
  sorry
