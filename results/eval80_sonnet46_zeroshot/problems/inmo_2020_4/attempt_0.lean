import Mathlib

theorem inmo_2020_4 (n : ℕ) (hn : n ≥ 3) (a : Fin n → ℝ)
    (hlt : 1 < a ⟨0, by omega⟩)
    (hmono : Monotone a)
    (hsum : ∑ i : Fin n, a i = 2 * (n : ℝ)) :
    ∑ k : Fin (n - 1), ∏ i : Fin (k.val + 1), a ⟨i.val, by
      have hk := k.isLt; have hi := i.isLt; omega⟩ ≤
    ∏ i : Fin n, a i := by sorry
