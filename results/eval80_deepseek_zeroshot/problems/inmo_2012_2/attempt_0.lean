import Mathlib

open Nat

theorem inmo_2012_2 (p q : Fin 4 → ℕ)
  (hp_prime : ∀ i, Nat.Prime (p i))
  (hq_prime : ∀ i, Nat.Prime (q i))
  (hp_lt0 : p 0 < p 1) (hp_lt1 : p 1 < p 2) (hp_lt2 : p 2 < p 3)
  (hq_lt0 : q 0 < q 1) (hq_lt1 : q 1 < q 2) (hq_lt2 : q 2 < q 3)
  (hp_diff : p 3 - p 0 = 8)
  (hq_diff : q 3 - q 0 = 8)
  (hp0 : p 0 > 5)
  (hq0 : q 0 > 5) : (30 : ℤ) ∣ (p 0 : ℤ) - (q 0 : ℤ) := by
  sorry
