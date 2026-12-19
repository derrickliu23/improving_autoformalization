import Mathlib

open Function

/-- The function f is defined on pairs of nonzero reals (with xy ≠ 0 implicitly ensuring both x ≠ 0 and y ≠ 0)
     and maps into the positive real numbers. We formalize the properties as axioms for a function f. -/
def Domain : Set (ℝ × ℝ) := { p : ℝ × ℝ | p.1 ≠ 0 ∧ p.2 ≠ 0 }

/-- We assume f is a function from the domain {(x, y) | x ≠ 0 ∧ y ≠ 0} to ℝ>0 satisfying the three properties. -/
variable (f : { p : ℝ × ℝ // p ∈ Domain } → ℝ) {f_pos : ∀ p, 0 < f p}

axiom f_mul_in_first_argument (x y z : ℝ) (hx : x ≠ 0) (hy : y ≠ 0) (hz : z ≠ 0) :
  f ⟨(x * y, z), ⟨(mul_ne_zero hx hy), hz⟩⟩ = f ⟨(x, z), ⟨hx, hz⟩⟩ * f ⟨(y, z), ⟨hy, hz⟩⟩

axiom f_mul_in_second_argument (x y z : ℝ) (hx : x ≠ 0) (hy : y ≠ 0) (hz : z ≠ 0) :
  f ⟨(x, y * z), ⟨hx, mul_ne_zero hy hz⟩⟩ = f ⟨(x, y), ⟨hx, hy⟩⟩ * f ⟨(x, z), ⟨hx, hz⟩⟩

axiom f_x_1_minus_x (x : ℝ) (hx : x ≠ 0) (hx1 : x ≠ 1) :
  f ⟨(x, 1 - x), ⟨hx, sub_ne_zero_of_ne (ne.symm hx1)⟩⟩ = 1

theorem inmo_2019_6 (x y : ℝ) (hx : x ≠ 0) (hy : y ≠ 0) :
  (∀ (x : ℝ) (hx : x ≠ 0), f ⟨(x, x), ⟨hx, hx⟩⟩ = 1 ∧ f ⟨(x, -x), ⟨hx, neg_ne_zero.mpr hx⟩⟩ = 1) ∧
  (f ⟨(x, y), ⟨hx, hy⟩⟩ * f ⟨(y, x), ⟨hy, hx⟩⟩ = 1) :=
by sorry
