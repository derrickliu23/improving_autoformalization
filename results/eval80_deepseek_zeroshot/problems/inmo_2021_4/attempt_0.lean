import Mathlib

def CardValue : Type := { x : ℕ // 1 ≤ x ∧ x ≤ 52 }

def consecutive (a b : CardValue) : Prop := a.val + 1 = b.val ∨ b.val + 1 = a.val

def consecutive_bool (a b : CardValue) : Bool :=
  a.val + 1 = b.val || b.val + 1 = a.val

def Permutation : Type := Equiv (Fin 52) CardValue

def Question : Type := { p : Fin 52 × Fin 52 // p.1 ≠ p.2 }

def answer (f : Permutation) (q : Question) : Bool :=
  let i := q.val.1
  let j := q.val.2
  consecutive_bool (f i) (f j)

inductive StrategyTree
  | leaf (pair : Fin 52 × Fin 52) : StrategyTree
  | node (q : Question) (true_branch false_branch : StrategyTree) : StrategyTree

def depth : StrategyTree → ℕ
  | StrategyTree.leaf _ => 0
  | StrategyTree.node _ t f => 1 + max (depth t) (depth f)

def run (f : Permutation) : StrategyTree → Fin 52 × Fin 52
  | StrategyTree.leaf pair => pair
  | StrategyTree.node q t_branch f_branch =>
      if answer f q then run f t_branch else run f f_branch

def wins (T : StrategyTree) : Prop :=
  ∀ (f : Permutation), consecutive (f (run T f).1) (f (run T f).2)

theorem inmo_2021_4 (k : ℕ) : (∃ (T : StrategyTree), depth T ≤ k ∧ wins T) ↔ 50 ≤ k := by sorry
