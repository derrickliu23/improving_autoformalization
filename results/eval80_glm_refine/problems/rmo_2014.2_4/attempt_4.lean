import Mathlib

open scoped Nat Finset

def P (n : ℕ) : ℕ :=
  if h : 2 ≤ n then
    let s := Finset.filter Nat.Prime (Finset.Icc 2 n)
    have hne : s.Nonempty := ⟨2, Finset.mem_filter.mpr ⟨Finset.mem_Icc.mpr ⟨le_refl 2, h⟩, Nat.prime_two⟩⟩
    s.max' hne
  else 0

def N (n : ℕ) : ℕ :=
  let p := P n
  have hex : ∃ q, Nat.Prime q ∧ q > p := by
    obtain ⟨q, hq, hqp⟩ := Nat.exists_infinite_primes (p + 1)
    exact ⟨q, hqp, Nat.lt_of_lt_of_le (Nat.lt_succ_self p) hq⟩
  Nat.find hex

theorem rmo_2014_2_4 (n : ℕ) (hn : 1 < n) (h_pn : Nat.Prime (n + 1)) :
    ∑ k ∈ Finset.Icc 2 n, (1 : ℚ) / (P k * N k) = (n - 1) / (2 * n + 2) := by
  sorry
