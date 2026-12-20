import Mathlib

-- Two card values are consecutive (differ by 1)
def Consec (a b : Fin 52) : Bool :=
  a.val + 1 == b.val || b.val + 1 == a.val

-- Strategy tree: DetStrategy q = tree asking at most q questions, then guessing
inductive DetStrategy : ℕ → Type where
  | guess : Fin 52 × Fin 52 → DetStrategy 0
  | ask : {q : ℕ} → Fin 52 × Fin 52 → (Bool → DetStrategy q) → DetStrategy (q + 1)

-- Run strategy s (with q questions available) against arrangement σ
-- σ i = card value at position i
def runStrategy : (q : ℕ) → DetStrategy q → (Fin 52 → Fin 52) → Fin 52 × Fin 52
  | 0, .guess p, _ => p
  | (q + 1), .ask pair cont, σ =>
      runStrategy q (cont (Consec (σ pair.1) (σ pair.2))) σ

-- Strategy wins if for every valid arrangement (permutation), the final guessed
-- positions have consecutive card values
def DetectorWins (q : ℕ) (s : DetStrategy q) : Prop :=
  ∀ σ : Equiv.Perm (Fin 52),
    let p := runStrategy q s σ
    (σ p.1).val + 1 = (σ p.2).val ∨ (σ p.2).val + 1 = (σ p.1).val

-- Main theorem: Detective can guarantee a win if and only if
-- she is allowed to ask at least 50 questions
theorem inmo_2021_4 : ∀ q : ℕ, (∃ s : DetStrategy q, DetectorWins q s) ↔ 50 ≤ q := by
  sorry
