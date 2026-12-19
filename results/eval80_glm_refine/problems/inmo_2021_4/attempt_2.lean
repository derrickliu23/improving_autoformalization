import Mathlib

open Classical

abbrev Card := Fin 52
abbrev Perm := Equiv.Perm Card

def areConsecutive (n m : ℕ) : Prop := n + 1 = m ∨ m + 1 = n

def Consecutive (p : Perm) (pair : Card × Card) : Prop :=
  areConsecutive (p pair.1).val (p pair.2).val

inductive QueryTree where
  | leaf : Card × Card → QueryTree
  | node : Card × Card → QueryTree → QueryTree → QueryTree

noncomputable def execute (T : QueryTree) (p : Perm) : Card × Card :=
  match T with
  | .leaf g => g
  | .node q yes no =>
    if Consecutive p q then execute yes p else execute no p

def IsWinning (T : QueryTree) : Prop :=
  ∀ p, Consecutive p (execute T p)

def depth (T : QueryTree) : ℕ :=
  match T with
  | .leaf _ => 0
  | .node _ l r => 1 + max (depth l) (depth r)

def DetectiveWins (K : ℕ) : Prop :=
  ∃ T : QueryTree, depth T ≤ K ∧ IsWinning T

theorem inmo_2021_4 (K : ℕ) : DetectiveWins K ↔ 50 ≤ K := by
  sorry
