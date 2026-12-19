import Mathlib

open Finset

/-- A finite set S of positive integers is called cardinal if it contains its own cardinality |S|.
We say f : ℕ+ → ℕ+ preserves cardinality if for every cardinal set S, the image f(S) is also cardinal.
The theorem states that the only possible values of f(2024) are 1, 2, and 2024, under this condition.
We model positive integers as a subtype, and define `CardinalSet` to capture the property.
We state that for any function f from positive integers to positive integers such that
the image of every cardinal set under f is again cardinal, the value f(2024) must be one of {1, 2, 2024}.
Note: We work with `ℕ` and restrict to positive values as needed, since Mathlib's `ℕ` includes 0. -/
def posInt := {n : ℕ // 0 < n}

instance : Coe posInt ℕ := ⟨Subtype.val⟩

def CardinalSet (S : Finset posInt) : Prop :=
  (S.card : posInt) ∈ S

theorem inmo_2024_4 :
    ∀ (f : posInt → posInt),
      (∀ (S : Finset posInt), CardinalSet S → CardinalSet (S.image f)) →
        f ⟨2024, Nat.pos_of_ne_zero (by decide)⟩ = ⟨1, Nat.pos_of_ne_zero rfl⟩ ∨
        f ⟨2024, Nat.pos_of_ne_zero (by decide)⟩ = ⟨2, Nat.pos_of_ne_zero (by decide)⟩ ∨
        f ⟨2024, Nat.pos_of_ne_zero (by decide)⟩ = ⟨2024, Nat.pos_of_ne_zero (by decide)⟩ :=
by sorry
