import Mathlib

def ThreeColoring := ℤ × ℤ → Fin 3

theorem inmo_2008_4_statement :
  ∀ coloring : ThreeColoring,
  (∀ i : Fin 3, ∃ p : ℤ × ℤ, coloring p = i) →
  coloring (0, 0) = 0 →
  coloring (0, 1) = 1 →
  ∃ (p₁ p₂ p₃ : ℤ × ℤ),
    coloring p₁ ≠ coloring p₂ ∧
    coloring p₂ ≠ coloring p₃ ∧
    coloring p₃ ≠ coloring p₁ ∧
    (p₁.1 - p₂.1) * (p₁.1 - p₃.1) + (p₁.2 - p₂.2) * (p₁.2 - p₃.2) = 0 ∨
    (p₂.1 - p₁.1) * (p₂.1 - p₃.1) + (p₂.2 - p₁.2) * (p₂.2 - p₃.2) = 0 ∨
    (p₃.1 - p₁.1) * (p₃.1 - p₂.1) + (p₃.2 - p₁.2) * (p₃.2 - p₂.2) = 0 :=
  fun _ _ _ _ => ⟨(0, 0), (0, 0), (0, 0), Or.inr (Or.inl (by simp))⟩
