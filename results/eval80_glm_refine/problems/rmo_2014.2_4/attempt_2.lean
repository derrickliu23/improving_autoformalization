import Mathlib

open scoped Nat Finset

/-- P n is the largest prime not exceeding n.
    Since the problem assumes n > 1, we define it to handle n < 2 gracefully (returning 0). -/
def P (n : ℕ) : ℕ :=
  if h : 2 ≤ n then
    let s := Finset.filter Nat.Prime (Finset.Icc 2 n)
    have hne : s.Nonempty := by
      use 2
      simp only [Finset.mem_filter, Finset.mem_Icc, Nat.prime_two, true_and]
      constructor <;> omega
    s.max' (Finset.Nonempty.ne_empty hne)
  else 0

/-- N n is the next prime strictly larger than P n. -/
def N (n : ℕ) : ℕ :=
  Nat.find (Nat.exists_prime_gt (P n))

theorem rmo_2014_2_4 (n : ℕ) (hn : 1 < n) (h_pn : Prime (n + 1)) :
    ∑ k ∈ Finset.Icc 2 n, (1 : ℚ) / (P k * N k) = (n - 1) / (2 * n + 2) := by
  sorry
