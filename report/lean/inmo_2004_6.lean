import Mathlib

def Five (N : ℕ) := Fin N × (Fin N × (Fin N × (Fin N × Fin N)))

def is_solution {N : ℕ} (p : Five N) : Prop :=
  let (a, (b, (c, (d, e)))) := p
  a.val ≠ 0 ∧ b.val ≠ 0 ∧ c.val ≠ 0 ∧ d.val ≠ 0 ∧ e.val ≠ 0 ∧
    a.val * b.val * c.val * d.val * e.val =
      5 * (b.val * c.val * d.val * e.val
         + a.val * c.val * d.val * e.val
         + a.val * b.val * d.val * e.val
         + a.val * b.val * c.val * e.val
         + a.val * b.val * c.val * d.val)

def Sol (N : ℕ) := { p : Five N // is_solution p }

-- The reference states `∀ N, Fintype.card (Sol N) % 2 = 1`; it fails at N = 0.
example : ¬ (∀ (N : ℕ) [Fintype (Sol N)], Fintype.card (Sol N) % 2 = 1) := by
  intro h
  haveI : IsEmpty (Sol 0) := ⟨fun ⟨p, _⟩ => p.1.elim0⟩
  haveI : Fintype (Sol 0) := Fintype.ofIsEmpty
  have := h 0
  simp at this
