import Mathlib
open Finset
open List

def abs_diff (a b : ℕ) : ℕ := max a b - min a b

theorem rmo_2002_4 (A B : Finset ℕ) (h_union : A ∪ B = Finset.Icc 1 10) (h_disj : A ∩ B = ∅)
    (hA_card : A.card = 5) (hB_card : B.card = 5) :
    let a_list := A.sort (·≤·)
    let b_list := (B.sort (·≤·)).reverse in
    a_list.length = 5 ∧ b_list.length = 5 ∧
    a_list.Sorted (·<·) ∧ b_list.Sorted (·>·) ∧
    a_list.toFinset = A ∧ b_list.toFinset = B ∧
    (∀ j : Fin 5, max (a_list.get j) (b_list.get j) ≥ 6) ∧
    (∑ j : Fin 5, abs_diff (a_list.get j) (b_list.get j)) = 25 := by
  sorry
