import Mathlib
import Mathlib.Data.Real.Basic

open Real

theorem rmo_2014_2_2 : ∀ {x y z : ℝ}, 0 < x → 0 < y → 0 < z →
    (y^2 + z^2) / x + (z^2 + x^2) / y + (x^2 + y^2) / z ≥ 2 * (x + y + z) := by sorry
