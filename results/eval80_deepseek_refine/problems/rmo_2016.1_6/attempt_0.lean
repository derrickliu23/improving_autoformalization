import Mathlib

def ArithmeticProgression (seq : ℕ → ℕ) : Prop :=
  ∃ a d, a > 0 ∧ d > 0 ∧ ∀ n, seq n = a + n * d

theorem rmo_2016_1_6 (seq : ℕ → ℕ) (h : ArithmeticProgression seq) :
    ∃ (f : ℕ → ℕ) (hf : StrictMono f) (r : ℚ), r > 1 ∧ ∀ k, (seq (f (k+1)) : ℚ) = r * (seq (f k) : ℚ) := by
  sorry
