import Mathlib

open Real

theorem inmo_2019_6 (f : {p : ℝ × ℝ // p.fst * p.snd ≠ 0} → ℝ≥0) (h1 : ∀ x y z : ℝ, x ≠ 0 → y ≠ 0 → z ≠ 0 → f ⟨(x * y, z), by simp [← mul_assoc, mul_comm]; exact mul_ne_zero ‹x ≠ 0› (mul_ne_zero ‹y ≠ 0› ‹z ≠ 0›)⟩ = f ⟨(x, z), by simp [mul_comm]; exact mul_ne_zero ‹x ≠ 0› ‹z ≠ 0›⟩ * f ⟨(y, z), by simp [mul_comm]; exact mul_ne_zero ‹y ≠ 0› ‹z ≠ 0›⟩)
    (h2 : ∀ x y z : ℝ, x ≠ 0 → y ≠ 0 → z ≠ 0 → f ⟨(x, y * z), by simp [mul_comm]; exact mul_ne_zero ‹x ≠ 0› (mul_ne_zero ‹y ≠ 0› ‹z ≠ 0›)⟩ = f ⟨(x, y), by simp [mul_comm]; exact mul_ne_zero ‹x ≠ 0› ‹y ≠ 0›⟩ * f ⟨(x, z), by simp [mul_comm]; exact mul_ne_zero ‹x ≠ 0› ‹z ≠ 0›⟩)
    (h3 : ∀ x : ℝ, x ≠ 0 → x ≠ 1 → f ⟨(x, 1 - x), by simpa using mul_ne_zero ‹x ≠ 0› (sub_ne_zero_of_ne (ne_symm ‹x ≠ 1›))⟩ = 1) :
    (∀ x : ℝ, x ≠ 0 → f ⟨(x, x), by simpa using mul_self_ne_zero (ne' ‹x ≠ 0›)⟩ = 1 ∧ f ⟨(x, -x), by simpa using mul_ne_zero ‹x ≠ 0› (neg_ne_zero.mpr ‹x ≠ 0›)⟩ = 1) ∧
    (∀ x y : ℝ, x ≠ 0 → y ≠ 0 → f ⟨(x, y), by simpa using mul_ne_zero ‹x ≠ 0› ‹y ≠ 0›⟩ * f ⟨(y, x), by simpa using mul_ne_zero ‹y ≠ 0› ‹x ≠ 0›⟩ = 1) := by sorry
