import Mathlib

open Finset

/-- A 5-digit number in base 10 is represented as a number `n` in the range `[10000, 99999]`.
    We say it contains the block `15` if there exists a digit position where the consecutive digits `1` then `5` occur.
    Additionally, the number must be divisible by 15, i.e., divisible by both 3 and 5.

    We formalize the property of containing the block "15" by decomposing the digits of `n` using `Nat.digits 10 n`,
    which returns the digits in little-endian order (least significant first), then checking if the sequence `[5, 1]`
    appears as consecutive elements in the reversed list (which corresponds to the usual left-to-right decimal representation).

    However, since the list is little-endian, the digit sequence "15" appears when for some `i`, 
    the digit at position `i+1` is `1` and at position `i` is `5`. But since we work with the list `[d₀, d₁, d₂, d₃, d₄]`
    where `n = d₄ d₃ d₂ d₁ d₀` in base 10, we need to check that for some `i ∈ Fin 4` (indexing the first of the two digits),
    we have that at the proper high positions, `1` is followed by `5`.

    Alternatively, we can work directly from the numeric value: `n` contains the block "15" if there exists `k`
    such that `n mod 10^(k+2) ≥ 15 * 10^k` and `n mod 10^(k+2) < 16 * 10^k`, and `10^k` divides `n div 10^k mod 100`.

    We use an equivalent definition: `containsBlock15 n` iff exists a position `k` (0 ≤ k ≤ 3) such that
    `(n / 10^k) % 100 = 15`.

    Since the problem states that numbers like 31545 and 34155 are valid, we confirm that:
      31545: (31545 / 10^1) % 100 = 3154 % 100 = 54 ✗
             (31545 / 10^2) % 100 = 315 % 100 = 15 ✓

    So the condition is: ∃ k ∈ {0, 1, 2, 3}, (n / 10^k) % 100 = 15.

    Also, `n` must be divisible by 15: `15 ∣ n`.

    The goal is to count how many such `n` exist.
-/
def containsBlock15 (n : ℕ) : Bool :=
  0 < n ∧ n < 100000 ∧
  10000 ≤ n ∧ -- Ensures exactly 5 digits
  ∃ k : ℕ, k ≤ 3 ∧ n / 10^k % 100 = 15

theorem rmo_2005_4 : #{n ∈ Icc 10000 99999 | containsBlock15 n ∧ 15 ∣ n} = 479 := by
  sorry
