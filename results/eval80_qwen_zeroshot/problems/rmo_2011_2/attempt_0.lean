import Mathlib

theorem rmo_2011_2 := by
  let n := 2011
  let A := List.range n
  let a : Fin n → ℕ := fun i => List.get (List.permutations (List.map (· + 1) A)).head i
  have h_perm : Multiset.univPerm (List.map (· + 1) A) := by unfold Multiset.univPerm; simp
  theorem_exists_j_k : ∃ j k, j < k ∧ |a j - (j + 1)| = |a k - (k + 1)| := by sorry
  exact h_perm → theorem_exists_j_k
  sorry
