import Mathlib

open Finset
open Sym2

-- Cards are numbered 1 to 52, represented by Fin 52 (0 to 51)
abbrev Fin52 := Fin 52

def consecutive (a b : Fin52) : Bool :=
  (a.val + 1 = b.val) ∨ (b.val + 1 = a.val)

def answer (σ : Equiv.Perm Fin52) : Sym2 Fin52 → Bool :=
  Sym2.lift ⟨fun a b => consecutive (σ a) (σ b), by
    intro a b
    simp [consecutive, or_comm]⟩

inductive Strategy : ℕ → Type
  | guess (p : Sym2 Fin52) : Strategy 0
  | query (p : Sym2 Fin52) (yes : Strategy k) (no : Strategy k) : Strategy (k+1)

def run (σ : Equiv.Perm Fin52) : ∀ {k}, Strategy k → Sym2 Fin52
  | 0, Strategy.guess p => p
  | k+1, Strategy.query p yes no =>
      if answer σ p then run σ yes else run σ no

def wins (σ : Equiv.Perm Fin52) {k} (s : Strategy k) : Prop :=
  answer σ (run σ s) = true

def solves (k : ℕ) : Prop :=
  ∃ (s : Strategy k), ∀ (σ : Equiv.Perm Fin52), wins σ s

theorem inmo_2021_4 (k : ℕ) : solves k ↔ 50 ≤ k := by
  sorry
