import Mathlib
import Std.Data.Matrix

open Std

variable {n : Nat}

def is_row_permutation (row : Fin n → Nat) : Prop :=
  ∀ k : Nat, 1 ≤ k ∧ k ≤ n → ∃ i : Fin n, row i = k

def is_symmetric (a : Matrix (Fin n) (Fin n) Nat) : Prop :=
  ∀ i j : Fin n, a i j = a j i

def diagonal_list (a : Matrix (Fin n) (Fin n) Nat) : List Nat :=
  List.map (fun i => a i i) (List.range n).map Fin.mk

def is_permutation_of_range (l : List Nat) (n : Nat) : Prop :=
  l.length = n ∧ ∀ k : Nat, 1 ≤ k ∧ k ≤ n → List.count k l = 1

theorem rmo_2001_4 :
  let a : Matrix (Fin n) (Fin n) Nat;
  (∀ i : Fin n, is_row_permutation (fun j => a i j)) ∧
  is_symmetric a ∧
  Odd n
  →
  is_permutation_of_range (diagonal_list a) n :=
by sorry
