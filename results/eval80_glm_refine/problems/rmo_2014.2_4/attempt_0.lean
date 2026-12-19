import Mathlib

open scoped Nat Finset

/-- P n is the largest prime not exceeding n.
    For n < 2, we define it to be 0 (though the problem assumes n > 1). -/
def P (n : ℕ) : ℕ :=
  if h : 2 ≤ n then
    (Finset.filter Prime (Finset.Icc 2 n)).max'
      (by simpa [Finset.mem_filter, Finset.mem_Icc] using ⟨2, Nat.prime_two, h⟩)
  else 0

/-- N n is the next prime strictly larger than P n. -/
def N (n : ℕ) : ℕ :=
  Nat.find (fun q => Prime q ∧ q > P n) (Nat.exists_prime_gt (P n))

theorem rmo_2014_2_4 (n : ℕ) (hn1 : 1 < n) (hn : Prime (n + 1)) :
    ∑ k ∈ Finset.Icc 2 n, (1 : ℚ) / (P k * N k) = (n - 1) / (2 * n + 2) := by
  sorry
