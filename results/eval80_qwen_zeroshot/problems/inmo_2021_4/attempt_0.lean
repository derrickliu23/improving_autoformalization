import Mathlib

/-- Models the game state: 52 distinct cards with unknown positions. -/
def Card : Type := Fin 52

/-- The hidden bijection from positions (0 to 51) to card numbers (1 to 52). -/
def HiddenPermutation : Type := Equiv.Perm (Fin 52)

/-- A "question" is a pair of positions (indices) the Detective asks about. -/
def Question : Type := (Fin 52 × Fin 52)

/-- The answer to a question (i, j) is true iff |π(i) - π(j)| = 1. -/
def Answer (π : HiddenPermutation) : Question → Bool
  | (i, j) => Bool.of ((|π i - π j|) = 1)

/-- A strategy for the Detective is a function that, given a sequence of previous questions and answers,
  returns the next question, or decides to stop and make a guess. -/
def Strategy : Type :=
  (List (Question × Bool)) → Option Question

/-- A guess is a pair of positions that the Detective claims have consecutive numbers. -/
def Guess := (Fin 52 × Fin 52)

/-- A win condition: the Detective wins if the guessed pair has consecutive numbers. -/
def Wins (π : HiddenPermutation) (g : Guess) : Prop :=
  |π g.1 - π g.2| = 1

/-- A complete game execution under a strategy σ and permutation π: produces a sequence of questions and answers
  until the strategy stops, then a final guess. We model the interaction as a partial function that unfolds
  the moves until the strategy returns none. Then the last action is a guess (we assume the strategy knows to guess
  after stopping). For formal purposes, we model "allowed questions" as a bound on the list length. -/
def GameOutcome (σ : Strategy) (π : HiddenPermutation) : List (Question × Bool) → Option (List (Question × Bool))
  | [] => σ [] >>= fun q => GameOutcome σ π [(q, Answer π q)]
  | qs => match σ qs with
    | none => some qs  -- strategy stops; game ends
    | some q => GameOutcome σ π (qs ++ [(q, Answer π q)])

/-- The Detective wins the game under strategy σ and permutation π if:
  - The strategy asks at most k questions.
  - The strategy eventually stops and makes a guess.
  - The final guess is a pair of consecutive-numbered cards.
  We assume that after stopping, the Detective picks a guess based on the history. So a full strategy includes a final guess function. -/
def FullStrategy : Type :=
  { σ : List (Question × Bool) → Option Question
  // ∃ guessFn : List (Question × Bool) → Option Guess,
     ∀ π, (∃ qs, GameOutcome σ π [] = some qs ∧ σ qs = none) →
           ∃ g, guessFn qs = some g ∧ Wins π g }

/-- We say the Detective can guarantee a win with k questions iff there exists a strategy that,
  for every possible hidden permutation, results in a win after at most k questions. -/
def CanGuaranteeWin (k : ℕ) : Prop :=
  ∃ strat : FullStrategy,
    ∀ π : HiddenPermutation,
      ∃ qs : List (Question × Bool),
        GameOutcome strat.val π [] = some qs ∧
        σ := strat.val
        strat.snd π (qs) ∧
        List.length qs ≤ k

theorem inmo_2021_4 : CanGuaranteeWin 50 ∧ ∀ k < 50, ¬CanGuaranteeWin k := by sorry
