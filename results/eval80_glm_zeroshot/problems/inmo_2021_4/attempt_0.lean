import Mathlib

def N := 52

abbrev Position := Fin N
abbrev Value := Fin N

-- The configuration of cards is a permutation of {0, ..., 51}
structure CardState where
  perm : Equiv Position Value

-- Two cards are consecutive if their values differ by 1 (in integer absolute value)
def isConsecutive (s : CardState) (i j : Position) : Prop :=
  Int.abs ((s.perm i).val - (s.perm j).val) = 1

abbrev Question := Position × Position

-- A strategy is a decision tree.
-- It can either Guess a pair of cards, or Ask a question and branch on the answer.
inductive Strategy where
  | Guess (p : Position × Position) : Strategy
  | Ask (q : Question) (yes no : Strategy) : Strategy

-- The depth of a strategy is the maximum number of questions asked along any path.
def Strategy.depth : Strategy → ℕ
  | .Guess _ => 0
  | .Ask _ yes no => 1 + max yes.depth no.depth

-- A strategy wins against a specific card configuration if following the
-- logic of the questions (truthfully) leads to a correct guess.
def winsAgainst (s : CardState) (strat : Strategy) : Prop :=
  match strat with
  | .Guess p => isConsecutive s p.1 p.2
  | .Ask q yes no =>
      if isConsecutive s q.1 q.2 then winsAgainst s yes else winsAgainst s no

-- The Detective can guarantee a win with budget k if there exists a strategy
-- of depth at most k that wins against every possible card configuration.
def canWin (k : ℕ) : Prop :=
  ∃ strat : Strategy, strat.depth ≤ k ∧ ∀ s : CardState, winsAgainst s strat

theorem inmo_2021_4 : canWin k ↔ k ≥ 50 := by
  sorry
