# Mathlib Cheat Sheet: Formalizing Number Theory Olympiad Statements in Lean 4

Everything below was checked against the Mathlib source tree supplied with this job (paths are relative to `Mathlib/`). Only the *statement* (theorem signature) matters here, so all examples end in `sorry`.

Typical problem shapes covered: divisibility of integer expressions, "find all tuples/triples with property P" (set equality), "prove there are infinitely many ...", "count the n in a range such that ...", primes and prime factorisations, gcd/lcm/coprimality, congruences and residues, perfect squares and sums of squares, floor/square-root expressions, factorials/binomials/digits, functional equations on `ℕ`, sequences, parity, tables/grids of numbers, families of integers indexed by `Fin r`, absolute values, `∃`/`∀` statements, extremal ("maximum possible value") statements, user-defined predicates ("call n *good* if ...").

---

## 1. Installation & Import

### 1.1 The one-line safe choice

```lean
import Mathlib
```

This pulls in the whole library (all files listed in `Mathlib.lean`). It is the safest option for statement-only work: nothing can be missing. It is slow to load, but correct. If you want a targeted import list, use the table below (all of these module paths exist in this version of the library).

### 1.2 Targeted imports (module path -> what you get)

| Topic | `import` line | Main declarations |
|---|---|---|
| Natural numbers, `ℕ` basics | `Mathlib.Data.Nat.Basic` (pulled in by everything below) | `Nat.succ`, `%`, `/`, `-` (truncated) |
| Integers | `Mathlib.Data.Int.Basic` (also pulled in transitively) | `ℤ`, `Int.natAbs`, `Int.toNat`, `Int.emod` |
| Primes on `ℕ` | `Mathlib.Data.Nat.Prime.Defs`, `Mathlib.Data.Nat.Prime.Basic`, `Mathlib.Data.Nat.Prime.Int`, `Mathlib.Data.Nat.Prime.Infinite`, `Mathlib.Data.Nat.Prime.Factorial`, `Mathlib.Data.Nat.Prime.Pow`, `Mathlib.Data.Nat.Prime.Nth` | `Nat.Prime`, `Nat.minFac`, `Nat.Primes` |
| gcd / lcm / coprime on `ℕ` | `Mathlib.Data.Nat.GCD.Basic`, `Mathlib.Data.Nat.GCD.BigOperators` | `Nat.gcd`, `Nat.lcm`, `Nat.Coprime` |
| gcd on `ℤ` | `Mathlib.Data.Int.GCD` | `Int.gcd`, `Int.lcm`, `Int.gcdA/gcdB` |
| gcd in general | `Mathlib.Algebra.GCDMonoid.Basic`, `Mathlib.Algebra.GCDMonoid.Nat`, `Mathlib.Algebra.GCDMonoid.Finset` | `gcd`, `lcm`, `Finset.gcd` |
| `IsCoprime` (Bezout style, any comm. ring) | `Mathlib.RingTheory.Coprime.Basic` | `IsCoprime` |
| Congruences | `Mathlib.Data.Nat.ModEq`, `Mathlib.Data.Int.ModEq` | `a ≡ b [MOD n]`, `a ≡ b [ZMOD n]` |
| Residue rings | `Mathlib.Data.ZMod.Defs`, `Mathlib.Data.ZMod.Basic` | `ZMod n`, `ZMod.val`, `ZMod.natCast_eq_zero_iff` |
| Divisor finsets | `Mathlib.NumberTheory.Divisors` | `Nat.divisors`, `Nat.properDivisors`, `Nat.divisorsAntidiagonal`, `Nat.Perfect` |
| Abundant/deficient etc. | `Mathlib.NumberTheory.FactorisationProperties` | `Nat.Abundant`, `Nat.Deficient`, `Nat.Pseudoperfect`, `Nat.Weird` |
| Arithmetic functions (σ, ω, Ω, μ, ζ) | `Mathlib.NumberTheory.ArithmeticFunction` | `ArithmeticFunction.sigma`, ... |
| Euler totient | `Mathlib.Data.Nat.Totient` | `Nat.totient` (`φ`) |
| Factorials / binomials | `Mathlib.Data.Nat.Factorial.Basic`, `.DoubleFactorial`, `.SuperFactorial`, `Mathlib.Data.Nat.Choose.Basic`, `.Central`, `.Multinomial`, `.Sum` | `Nat.factorial`, `Nat.choose`, `Nat.centralBinom`, `Nat.descFactorial`, `Nat.ascFactorial`, `Nat.multichoose` |
| Fibonacci | `Mathlib.Data.Nat.Fib.Basic` | `Nat.fib` |
| Digits / bases | `Mathlib.Data.Nat.Digits.Defs` (older name `Mathlib.Data.Nat.Digits` does NOT exist here), `Mathlib.Data.Nat.Digits.Div`, `Mathlib.Data.Nat.Digits.Lemmas` | `Nat.digits`, `Nat.ofDigits` |
| Prime factorisation | `Mathlib.Data.Nat.Factors`, `Mathlib.Data.Nat.PrimeFin`, `Mathlib.Data.Nat.Factorization.Defs`, `.Basic` | `Nat.primeFactorsList`, `Nat.primeFactors`, `Nat.factorization` |
| p-adic valuation | `Mathlib.NumberTheory.Padics.PadicVal.Defs`, `.Basic` | `padicValNat`, `padicValInt`, `padicValRat` |
| Squares / squarefree | `Mathlib.Algebra.Group.Even`, `Mathlib.Algebra.Squarefree.Basic`, `Mathlib.Data.Nat.Squarefree` | `IsSquare`, `Squarefree` |
| Parity | `Mathlib.Algebra.Ring.Parity` | `Even`, `Odd` |
| Integer square root, logs | `Mathlib.Data.Nat.Sqrt`, `Mathlib.Data.Int.Sqrt`, `Mathlib.Data.Nat.Log`, `Mathlib.Data.Int.Log` | `Nat.sqrt`, `Int.sqrt`, `Nat.log`, `Nat.clog` |
| Real square root | `Mathlib.Data.Real.Sqrt` | `Real.sqrt`, notation `√x` |
| Floor / ceiling | `Mathlib.Algebra.Order.Floor` (re-exports `.Defs`, `.Ring`, `.Semiring`, `.Div`) | `Int.floor`, `Int.ceil`, `Int.fract`, `Nat.floor`, `Nat.ceil` |
| Finite sums/products | `Mathlib.Algebra.BigOperators.Group.Finset.Defs` (and `.Basic`) | `∑ x ∈ s, f x`, `∏ x ∈ s, f x` |
| Finsets, intervals | `Mathlib.Data.Finset.Basic`, `Mathlib.Data.Finset.Card`, `Mathlib.Order.Interval.Finset.Defs`, `Mathlib.Data.Finset.Interval` | `Finset.range`, `Finset.Icc`, `Finset.filter`, `Finset.card` |
| Cardinality of sets | `Mathlib.Data.Set.Card`, `Mathlib.SetTheory.Cardinal.Finite`, `Mathlib.Data.Fintype.Card` | `Set.ncard`, `Set.encard`, `Nat.card`, `Fintype.card` |
| Infinite sets | `Mathlib.Data.Set.Finite.Basic` / `Mathlib.Data.Finite.Defs` | `Set.Infinite`, `Set.Finite` |
| Positive naturals | `Mathlib.Data.PNat.Defs`, `Mathlib.Data.PNat.Basic`, `Mathlib.Data.PNat.Prime`, `Mathlib.Data.PNat.Notation` | `ℕ+`, `PNat` |
| Rationals | `Mathlib.Data.Rat.Defs` | `ℚ`, `Rat.num`, `Rat.den` |
| Matrices | `Mathlib.Data.Matrix.Basic` | `Matrix (Fin n) (Fin n) ℤ` |
| Pythagorean triples | `Mathlib.NumberTheory.PythagoreanTriples` | `PythagoreanTriple x y z` |
| Sums of two / four squares | `Mathlib.NumberTheory.SumTwoSquares`, `Mathlib.NumberTheory.SumFourSquares` | `Nat.eq_sq_add_sq_iff`, `Nat.sum_four_squares` |
| Pell equation | `Mathlib.NumberTheory.Pell` | `Pell.Solution₁` |
| `ℤ[√d]`, Gaussian integers | `Mathlib.NumberTheory.Zsqrtd.Basic`, `Mathlib.NumberTheory.Zsqrtd.GaussianInt` | `ℤ√d`, `Zsqrtd.norm`, `GaussianInt` |
| Quadratic residues | `Mathlib.NumberTheory.LegendreSymbol.Basic`, `.JacobiSymbol`, `.QuadraticReciprocity` | `legendreSym`, `jacobiSym` |
| Wilson's theorem | `Mathlib.NumberTheory.Wilson` | `ZMod.wilsons_lemma` |
| Fermat/Mersenne numbers | `Mathlib.NumberTheory.Fermat`, `Mathlib.NumberTheory.LucasLehmer` | `Nat.fermatNumber`, `mersenne` |
| Primorial, prime counting | `Mathlib.NumberTheory.Primorial`, `Mathlib.NumberTheory.PrimeCounting` | `primorial`, `Nat.primeCounting` |
| Harmonic numbers | `Mathlib.NumberTheory.Harmonic.Defs` | `harmonic` |
| Smooth numbers | `Mathlib.NumberTheory.SmoothNumbers` | `Nat.smoothNumbers`, `Nat.factoredNumbers` |
| Frobenius (coin) number | `Mathlib.NumberTheory.FrobeniusNumber` | `FrobeniusNumber` |
| Fermat's Last Theorem | `Mathlib.NumberTheory.FLT.Basic` | `FermatLastTheoremWith`, `FermatLastTheoremFor` |
| Bertrand's postulate | `Mathlib.NumberTheory.Bertrand` | `Nat.exists_prime_lt_and_le_two_mul` |
| Chinese remainder | `Mathlib.Data.Nat.ChineseRemainder`, `Mathlib.Data.ZMod.Basic` | `Nat.chineseRemainder` |
| Fermat-Euler, Fermat little | `Mathlib.FieldTheory.Finite.Basic` | `Nat.ModEq.pow_totient`, `ZMod.pow_card_sub_one_eq_one` |
| Primes in arithmetic progressions | `Mathlib.NumberTheory.PrimesCongruentOne`, `Mathlib.NumberTheory.LSeries.PrimesInAP` | `Nat.infinite_setOf_prime_modEq_one`, `Nat.setOf_prime_and_eq_mod_infinite` |

### 1.3 Namespaces / scopes to open

A recommended header for statements (this is all you need):

```lean
import Mathlib

open scoped Nat        -- enables  n !  (factorial)  and  φ n  (totient)
open scoped Finset     -- enables  #s  as notation for  s.card
```

Which notations are global and which are scoped (all verified in the source):

| Notation | Meaning | Needs `open`? |
|---|---|---|
| `ℕ`, `ℤ`, `ℚ`, `ℝ`, `ℕ+` | number types | no |
| `a ∣ b` (type `\|` with backslash-mid, U+2223) | divisibility | no |
| `a ≡ b [MOD n]` | `Nat.ModEq n a b` (i.e. `a % n = b % n`) | no |
| `a ≡ b [ZMOD n]` | `Int.ModEq n a b`, with `n : ℤ` | no |
| `⌊x⌋` | `Int.floor x : ℤ` | no |
| `⌈x⌉` | `Int.ceil x : ℤ` | no |
| `⌊x⌋₊`, `⌈x⌉₊` | `Nat.floor x`, `Nat.ceil x : ℕ` | no (type `\lfloor`, then `\_+`) |
| `√x` | `Real.sqrt x` | no |
| `\|x\|` | `abs x` | no (no whitespace right after the first bar or before the last bar) |
| `∑ i ∈ s, f i`, `∏ i ∈ s, f i` | `Finset.sum`, `Finset.prod` | no (`open BigOperators` is not needed) |
| `∑ i, f i` | sum over `Finset.univ` (finite type such as `Fin n`) | no |
| `∑ i ∈ s with p i, f i` | sum over a filtered finset | no |
| `ℤ√d` | `Zsqrtd d` (the ring `ℤ[√d]`) | no |
| `n !` and `(n)!` | `Nat.factorial n` | `open scoped Nat` (or `open Nat`) |
| `n ‼` | `Nat.doubleFactorial n` | `open scoped Nat` |
| `sf n` | `Nat.superFactorial n` | `open scoped Nat` |
| `φ n` | `Nat.totient n` | `open scoped Nat` |
| `#s` | `Finset.card s` | `open scoped Finset` (or `open Finset`) |
| `π n`, `π' n` | `Nat.primeCounting n`, `Nat.primeCounting' n` | `open scoped Nat.Prime` |
| `σ k n`, `ω n`, `Ω n`, `μ n`, `ζ n` | `ArithmeticFunction.sigma k n`, `cardDistinctFactors`, `cardFactors`, `moebius`, `zeta` | `open scoped ArithmeticFunction` (σ, ω, Ω, μ, ζ can also be scoped one-by-one with `open scoped ArithmeticFunction.sigma` etc.) |
| `J(a \| b)` | `jacobiSym a b` | `open scoped NumberTheorySymbols` |
| `ordProj[p] n`, `ordCompl[p] n` | `p ^ n.factorization p`, `n / p ^ n.factorization p` | no |
| `n#` for primorial | only a *local* notation inside `Primorial.lean`; write `primorial n` | not available |
| `ℤ[i]` for Gaussian integers | only a *local* notation inside Mathlib; write `GaussianInt` or `ℤ√(-1)` | not available |

Important about `open`:
- Prefer **qualified names** (`Nat.Prime p`, `Nat.gcd a b`, `Nat.factorial n`) or dot notation (`p.Prime`, `n.divisors`, `a.gcd b`). This avoids every ambiguity listed in Section 4.
- `open Nat` makes `Prime p` ambiguous between `Nat.Prime p` and the general `_root_.Prime p`, and makes `sqrt` ambiguous with `Real.sqrt` if `open Real` is also present. If you use `open Nat Real`, always write `Nat.Prime`, `Nat.sqrt` and `Real.sqrt`/`√` explicitly.
- The notation `π` means `Real.pi` after `open Real` and `Nat.primeCounting` after `open scoped Nat.Prime`; do not open both.
- The old `open BigOperators` line is unnecessary (the `∑`/`∏` notation is global); `open scoped BigOperators` is still accepted but is a no-op.
- The old binder syntax `∑ x in s, f x` is deprecated; write `∑ x ∈ s, f x`.

### 1.4 Universe/typeclass setup you may need

- A hypothesis `[Fact p.Prime]` (written exactly like that, with `Fact`) is needed for statements about `ZMod p` being a field, `legendreSym p a`, and `Nat.Prime.sq_add_sq`.
- Decidability: filters such as `Finset.filter (fun n => n.Prime) ...` need a `DecidablePred` instance. For `Nat.Prime`, `Nat.divisors`, `∣` on `ℕ`/`ℤ`, `%`, `=`, `<` instances exist. For predicates you define yourself with `def ... : Prop := ∃ ...`, there is no instance. In a statement either use `open Classical in` before the theorem, or use `Set.ncard` of a `Set`, which needs no decidability.

---

## 2. Available Namespaces and Symbols

### 2.1 Number types and coercions

| Object | Meaning | Notes |
|---|---|---|
| `ℕ` (`Nat`) | natural numbers, includes `0` | subtraction truncates: `3 - 5 = 0`; `/` is floor division; `%` remainder |
| `ℤ` (`Int`) | integers | `/` is `Int.ediv` (Euclidean/floor for positive divisor): `(-7) / 2 = -4`, `(-7) % 2 = 1`; `%` is always `≥ 0` for a positive modulus |
| `ℕ+` (`PNat`) | positive naturals | coerces to `ℕ` via `(n : ℕ)`; literals `(3 : ℕ+)`; `n.val`, `n.pos` |
| `ℚ`, `ℝ` | rationals and reals | exact division `/` |
| `ZMod n` | integers mod `n` (`ZMod 0 = ℤ`, `ZMod (n+1) = Fin (n+1)`) | a commutative ring; a field when `n` is prime and `[Fact n.Prime]` |
| `Fin n` | `{0,...,n-1}` | index type; `(i : ℕ)` is `i.val` |
| `(n : ℤ)`, `(n : ℝ)`, `((n : ℤ) : ℚ)` | casts from `ℕ`, `ℤ` | explicit type ascription writes `Nat.cast`/`Int.cast` |
| `Int.natAbs z`, `Int.toNat z`, `z.natAbs` | `ℤ → ℕ` | `natAbs` = absolute value, `toNat` truncates negatives to 0 |
| `\|x\|` | absolute value in an ordered ring | for `x : ℤ`, `\|x\| : ℤ` |
| `Int.sign`, `Int.natCast_dvd_natCast` etc. | sign and cast lemmas | `(a : ℤ) ∣ b ↔ a ∣ b` is `Int.natCast_dvd_natCast` |

### 2.2 Divisibility, gcd, lcm, coprime

- `a ∣ b` : `Dvd.dvd a b`. In every semiring/monoid: `∃ c, b = a * c`. Works on `ℕ`, `ℤ`, `ℚ`, polynomials, etc.
- `Nat.gcd a b : ℕ`, `Nat.lcm a b : ℕ` (both core). Dot form: `a.gcd b`.
- `Int.gcd a b : ℕ` (note: result is `ℕ`, arguments in `ℤ`), `Int.lcm a b : ℕ`.
- `gcd a b`, `lcm a b` (root, GCDMonoid): works in any `GCDMonoid`; on `ℤ` it returns `ℤ`; on `ℕ` it equals `Nat.gcd`.
- `Nat.Coprime a b : Prop` := `Nat.gcd a b = 1` (note spelling `Coprime`, capital C; `Nat.coprime` is the old name and does not exist).
- `IsCoprime a b : Prop` := `∃ u v, u * a + v * b = 1` for any commutative semiring. On `ℤ`, `IsCoprime a b ↔ Int.gcd a b = 1` (`Int.isCoprime_iff_gcd_eq_one`). On `ℕ`, `IsCoprime` is almost always false; use `Nat.Coprime`.
- `Finset.gcd s f`, `Finset.lcm s f`, `List.gcd`, `Multiset.gcd`.
- `Nat.gcdA`, `Nat.gcdB`, `Nat.xgcd`, `Int.gcdA`, `Int.gcdB` (Bezout coefficients).
- Pairwise coprimality: `Pairwise (fun i j => Nat.Coprime (a i) (a j))` or `Set.Pairwise`.

### 2.3 Primes and factorisation

- `Nat.Prime p` (also `p.Prime`) : `Irreducible p`; `p ≥ 2` and only divisors `1` and `p`. Decidable.
- `Prime p` (root): general definition for any `CommMonoidWithZero`; for `p : ℤ` it also allows negatives, e.g. `Prime (-3 : ℤ)`. Bridge lemmas: `Nat.prime_iff : p.Prime ↔ _root_.Prime p`, `Nat.prime_iff_prime_int : p.Prime ↔ Prime (p : ℤ)`.
- `Irreducible x` (root).
- `Nat.Primes` : subtype `{p // p.Prime}`.
- `Nat.minFac n : ℕ` : smallest prime factor (`1` for `n = 1`, `2` for `0`).
- `Nat.primeFactorsList n : List ℕ` : prime factors with multiplicity, sorted (this version's name; older name `Nat.factors` / `Nat.primeFactors` as a list no longer applies).
- `Nat.primeFactors n : Finset ℕ` : set of distinct prime divisors.
- `Nat.factorization n : ℕ →₀ ℕ` : exponent function, `n.factorization p` is the exponent of `p` in `n` (`0` if `n = 0`).
- `padicValNat p n : ℕ` : exponent of `p` in `n` (`0` if `n = 0` or `p = 1`). `padicValInt p z : ℕ`, `padicValRat p q : ℤ`.
- `Nat.maxPowDiv p n`, `ordProj[p] n`, `ordCompl[p] n`.
- `emultiplicity`, `multiplicity` (`Mathlib.RingTheory.Multiplicity`) generalise `padicValNat`.
- `Squarefree n` (root, any monoid) : `∀ x, x * x ∣ n → IsUnit x`.
- `Nat.smoothNumbers n`, `Nat.factoredNumbers s : Set ℕ`, `Nat.primesBelow n : Finset ℕ`.
- `Nat.nth p k : ℕ` : the `k`-th (0-indexed) natural satisfying `p`; `Nat.nth Nat.Prime 0 = 2`. `Nat.count p n : ℕ` : number of `k < n` with `p k` (needs `[DecidablePred p]`).
- `Nat.primeCounting n` (`π n` after `open scoped Nat.Prime`) : number of primes `≤ n`; `Nat.primeCounting' n` counts primes `< n`.
- `primorial n : ℕ` (root namespace) : product of primes `≤ n`.

### 2.4 Divisors and arithmetic functions

- `Nat.divisors n : Finset ℕ` (positive divisors; `Nat.divisors 0 = ∅`).
- `Nat.properDivisors n : Finset ℕ` (divisors `< n`).
- `Nat.divisorsAntidiagonal n : Finset (ℕ × ℕ)` : pairs `(a, b)` with `a * b = n`.
- `Nat.Perfect n : Prop` : `∑ i ∈ properDivisors n, i = n ∧ 0 < n`.
- `Nat.Abundant n`, `Nat.Deficient n`, `Nat.Pseudoperfect n`, `Nat.Weird n`.
- `Nat.totient n` (`φ n`) : count of `a < n` with `Nat.Coprime n a`.
- `ArithmeticFunction.sigma k` (`σ k`) : `σ k n = ∑ d ∈ n.divisors, d ^ k`; `ArithmeticFunction.cardDistinctFactors` (`ω`), `ArithmeticFunction.cardFactors` (`Ω`), `ArithmeticFunction.moebius` (`μ`, values in `ℤ`), `ArithmeticFunction.zeta` (`ζ`), `ArithmeticFunction.id`, `ArithmeticFunction.pow k`. They are bundled functions with a coercion, so `σ 1 n` and `ArithmeticFunction.sigma 1 n` both work.
- Not defined as separate constants (write them yourself): `d(n)` the number of divisors is `(Nat.divisors n).card` (or `σ 0 n`); `s(n)` sum of divisors is `∑ d ∈ n.divisors, d` (or `σ 1 n`).

### 2.5 Congruences and residues

- `a ≡ b [MOD n]` for `a b n : ℕ`; `a ≡ b [ZMOD n]` for `a b n : ℤ`. Both unfold to `a % n = b % n`.
- `Nat.ModEq n a b`, `Int.ModEq n a b` : the underlying defs (note argument order: modulus first).
- `(a : ZMod n) = (b : ZMod n)` is equivalent to a congruence: `ZMod.natCast_eq_natCast_iff a b n : (a : ZMod n) = b ↔ a ≡ b [MOD n]`, `ZMod.intCast_eq_intCast_iff a b n : ... ↔ a ≡ b [ZMOD n]`, `ZMod.natCast_eq_zero_iff a n : (a : ZMod n) = 0 ↔ n ∣ a`, `ZMod.intCast_zmod_eq_zero_iff_dvd a n : (a : ZMod n) = 0 ↔ (n : ℤ) ∣ a`.
- `Int.emod`, `Int.ediv` (`%`, `/` on `ℤ`), `Int.tdiv`/`Int.tmod` (truncation), `Int.fdiv`/`Int.fmod` (floor), `Nat.mod`, `Nat.div`, `Nat.divExact`.
- `ZMod.val : ZMod n → ℕ`, `ZMod.valMinAbs`, units `(ZMod n)ˣ`.
- `IsSquare (x : ZMod p)` : quadratic residue condition; `legendreSym p a : ℤ` (`[Fact p.Prime]`; returns `0`, `1` or `-1`); `jacobiSym a b : ℤ` (`a : ℤ`, `b : ℕ`; `J(a | b)` after `open scoped NumberTheorySymbols`); `quadraticChar`.
- Order of an element: `orderOf (x : ZMod n)` or in a unit group.

### 2.6 Squares, parity, sums of squares

- `IsSquare a` := `∃ r, a = r * r` (in `ℕ`, `ℤ`, `ZMod n`, ...). A "perfect square" can also be written `∃ k : ℕ, n = k ^ 2`.
- `Even a` := `∃ r, a = r + r`; `Odd a` := `∃ k, a = 2 * k + 1`. Both are for any semiring (`Odd` needs a semiring, `Even` just `Add`). You can instead write `a % 2 = 0`, `a % 2 = 1`, or `2 ∣ a`.
- `Nat.sqrt n : ℕ` : floor of the square root (largest `r` with `r * r ≤ n`); `Int.sqrt z : ℤ` (0 for negatives).
- `Real.sqrt x : ℝ` (notation `√x`, equals `0` for negative `x`); `NNReal.sqrt`.
- `Nat.log b n`, `Nat.clog b n`, `Int.log b x`, `Real.logb`, `Real.log` for logarithms.
- `Nat.eq_sq_add_sq_iff : (∃ x y : ℕ, n = x ^ 2 + y ^ 2) ↔ ∀ {q : ℕ}, q.Prime → q % 4 = 3 → Even (padicValNat q n)` (for the shape of such statements).
- `Nat.Prime.sq_add_sq {p : ℕ} [Fact p.Prime] (hp : p % 4 ≠ 3) : ∃ a b : ℕ, a ^ 2 + b ^ 2 = p`.
- `Nat.sum_four_squares (n : ℕ) : ∃ a b c d : ℕ, a ^ 2 + b ^ 2 + c ^ 2 + d ^ 2 = n` (Lagrange).
- `Int.sq_add_sq_of_two_mul_sq_add_sq`, `sq_add_sq_mul` (Brahmagupta-Fibonacci identity), `Nat.sq_add_sq_mul`.
- `PythagoreanTriple (x y z : ℤ) : Prop` := `x * x + y * y = z * z`. Related: `PythagoreanTriple.coprime_classification`, `PythagoreanTriple.isPrimitiveClassified_of_coprime`.

### 2.7 Floor, ceiling, fractional part, absolute value

- `⌊x⌋ : ℤ` (`Int.floor`, needs `FloorRing`: fine for `ℚ`, `ℝ`, `ℤ`).
- `⌈x⌉ : ℤ` (`Int.ceil`), `Int.fract x : α` (fractional part `x - ⌊x⌋`).
- `⌊x⌋₊ : ℕ` (`Nat.floor`, needs `FloorSemiring`; `0` for negative `x`), `⌈x⌉₊ : ℕ`.
- `Nat.floor_div_eq_div`, `Int.floor_natCast`, `Nat.floor_natCast`, `Real.floor_real_sqrt_eq_nat_sqrt : ⌊√(a : ℝ)⌋ = Nat.sqrt a`, `Real.nat_floor_real_sqrt_eq_nat_sqrt : ⌊√(a : ℝ)⌋₊ = Nat.sqrt a`.
- `|x|` (`abs x`), `Int.natAbs`.
- `max a b`, `min a b`, `Int.sign`.

### 2.8 Factorials, binomials, special sequences

| Function | Meaning |
|---|---|
| `Nat.factorial n` (`n !`, `(n)!`) | `n!` |
| `Nat.doubleFactorial n` (`n ‼`) | `n!!` |
| `Nat.superFactorial n` (`sf n`) | `∏ k ≤ n, k!` |
| `Nat.descFactorial n k` | `n (n-1) ... (n-k+1)` |
| `Nat.ascFactorial n k` | `n (n+1) ... (n+k-1)` |
| `Nat.choose n k` | binomial coefficient `C(n, k)` (`0` if `k > n`) |
| `Nat.centralBinom n` | `C(2n, n)` |
| `Nat.multichoose n k` | multiset coefficient |
| `Nat.fib n` | Fibonacci: `fib 0 = 0`, `fib 1 = 1` |
| `Nat.fermatNumber n` | `2 ^ 2 ^ n + 1` |
| `mersenne p` | `2 ^ p - 1` (root namespace) |
| `harmonic n : ℚ` | `∑ i ∈ range n, 1 / (i + 1)` |
| `Nat.size`, `Nat.bits`, `Nat.testBit`, `Nat.xor`, `Nat.land`, `Nat.lor`, `<<<`, `>>>` | binary representation |
| `Nat.dist a b` | `(a - b) + (b - a)` truncated, i.e. `\|a - b\|` on `ℕ` |

Powers: `x ^ n` with `n : ℕ` is `Monoid.npow` (works in `ℕ`, `ℤ`, `ℚ`, `ℝ`, `ZMod n`). `x ^ (r : ℝ)` is real power `Real.rpow` and needs a real exponent.

### 2.9 Digits and bases

- `Nat.digits b n : List ℕ` : digits of `n` in base `b`, **least significant first**; `Nat.digits 10 123 = [3, 2, 1]`; `Nat.digits 10 0 = []`.
- `Nat.ofDigits b L : α` (any semiring `α`) : inverse; `Nat.ofDigits 10 [3, 2, 1] = 123`. `Nat.ofDigits_digits b n : ofDigits b (digits b n) = n`.
- Digit sum: `(Nat.digits 10 n).sum`. Number of digits: `(Nat.digits 10 n).length` (equal to `Nat.log 10 n + 1` for `n > 0`).
- Sum of digits statements: `Nat.modEq_nine_digits_sum`, `Nat.modEq_three_digits_sum`, `Nat.three_dvd_iff`, `Nat.nine_dvd_iff`, `Nat.eleven_dvd_iff`.
- Reversal of digits: `(Nat.digits 10 n).reverse`; palindromic: `(Nat.digits 10 n).reverse = Nat.digits 10 n` (the field `List.Palindrome` also exists).

### 2.10 Finite sets, sums, counting

- `Finset.range n = {0, ..., n-1}`; `Finset.Icc a b`, `Finset.Ico a b`, `Finset.Ioc a b`, `Finset.Ioo a b` (closed/half-open/open integer intervals; work on `ℕ`, `ℤ`, `Fin n`, `ℕ+`).
- `Finset.filter p s` written `{x ∈ s | p x}` (or `s.filter p`); `Finset.card s` (`s.card`, or `#s` after `open scoped Finset`); `Finset.image`, `Finset.univ`, `Finset.product` (`s ×ˢ t`), `Finset.powerset`.
- `∑ i ∈ Finset.Icc 1 n, f i`, `∏ i ∈ Finset.range n, f i`; `∑ i : Fin n, f i` or `∑ i, f i` (over a `Fintype`); nested `∑ i, ∑ j, a i j`; double index form `∑ i ∈ s, ∑ j ∈ t, ...` or `∑ (i ∈ s) (j ∈ t), ...`.
- `Fintype.card α` (cardinality of a finite type); `Nat.card α` (cardinality of any type, `0` if infinite).
- Sets: `Set.Infinite s`, `Set.Finite s`, `s.ncard : ℕ` (`0` if infinite), `s.encard : ℕ∞`; set-builder `{n : ℕ | P n}`, pairs/triples `{(a, b) : ℕ × ℕ | P a b}`, `{(a, b, c) : ℕ × ℕ × ℕ | P a b c}`; explicit set `{1, 2, 3}`; `Set.Icc a b`, `Set.Ioo a b`.
- Extremal: `IsGreatest S m : Prop` (`m ∈ S ∧ m ∈ upperBounds S`), `IsLeast S m`, `sSup S`, `sInf S`, `Nat.find`, `Nat.sInf_mem`.
- Pigeonhole style statements: `Finset.exists_ne_map_eq_of_card_lt_of_maps_to`, `Fintype.exists_ne_map_eq_of_card_lt`.
- Ordering: `Pairwise`, `StrictMono f`, `Monotone f`, `Function.Injective f`, `Function.Surjective f`, `Function.Bijective f`.
- Tuples of different arity: `Fin r → ℤ`, `(a : Fin 3 → ℕ)` with `a 0, a 1, a 2`, `![a, b, c]` (vector literal), `Fin.sum_univ_three`, `Matrix (Fin n) (Fin m) α` with entries `M i j`.

### 2.11 Pell equation, quadratic integers

- `ℤ√d` (type `Zsqrtd d`): elements are `⟨re, im⟩` representing `re + im * √d`; fields `z.re`, `z.im`; `Zsqrtd.sqrtd : ℤ√d` is `√d`; `z.norm : ℤ` equals `re * re - d * im * im`; conjugate `star z`; `Zsqrtd.ofInt`.
- `GaussianInt` := `ℤ√(-1)` (norm `Zsqrtd.norm`, `GaussianInt.toComplex`).
- `Pell.Solution₁ d` : the solutions of `x ^ 2 - d * y ^ 2 = 1` as a group; `Pell.Solution₁.x`, `.y`, `Pell.Solution₁.IsFundamental`. Existence: `Pell.exists_of_not_isSquare`.
- Pell equation as a plain statement: `x ^ 2 - d * y ^ 2 = 1` in `ℤ`.

### 2.12 Named theorems often relevant to the *shape* of a statement

(You do not need them to state a problem, but their exact forms show the idiomatic way of stating things.)

- `Nat.exists_infinite_primes (n : ℕ) : ∃ p, n ≤ p ∧ Nat.Prime p`; `Nat.infinite_setOf_prime : {p | Nat.Prime p}.Infinite`.
- `Nat.infinite_setOf_prime_modEq_one {k : ℕ} (hk0 : k ≠ 0) : Set.Infinite {p : ℕ | Nat.Prime p ∧ p ≡ 1 [MOD k]}`.
- `Nat.setOf_prime_and_eq_mod_infinite` : Dirichlet's theorem (file `NumberTheory/LSeries/PrimesInAP.lean`).
- `Nat.exists_prime_lt_and_le_two_mul` : Bertrand's postulate.
- `Nat.ModEq.pow_totient {x n : ℕ} (h : Nat.Coprime x n) : x ^ φ n ≡ 1 [MOD n]`.
- `ZMod.wilsons_lemma [Fact p.Prime] : ((p - 1)! : ZMod p) = -1`.
- `add_pow` (binomial theorem), `Nat.sum_range_choose`, `Nat.choose_symm`.
- `fermatLastTheoremFour`, `FermatLastTheoremFor n`, `FermatLastTheoremWith R n` (statements about `a ^ n + b ^ n = c ^ n`).
- `Nat.sum_totient (n : ℕ) : ∑ m ∈ n.divisors, φ m = n`.

---

## 3. Minimal Usage Examples

All examples use `import Mathlib` and are self-contained (every example is the *complete* file needed). The statements are my own illustrations; they only demonstrate syntax and types.

### 3.0 Header used throughout

```lean
import Mathlib

open scoped Nat Finset
```

### 3.1 Divisibility in `ℤ` and `ℕ`, hypotheses and implications

```lean
import Mathlib

open scoped Nat Finset

-- Statement over ℤ: the numeral 6 is elaborated as an integer because n : ℤ.
theorem ex_dvd_int (n : ℤ) : 6 ∣ n ^ 3 - n := by
  sorry

-- Hypothesis-to-conclusion form. All of x, y, k live in ℤ.
theorem ex_dvd_hyp (x y : ℤ) (h : 5 ∣ x ^ 2 + y ^ 2) : 5 ∣ (x - 2 * y) * (x + 2 * y) := by
  sorry

-- In ℕ, "positive" must be stated explicitly because 0 ∈ ℕ.
theorem ex_dvd_nat (a b : ℕ) (ha : 0 < a) (h : a ∣ b) (hb : 0 < b) : a ≤ b := by
  sorry
```

Explanation: the divisibility symbol is `∣` (U+2223, type `\mid`), not the ASCII bar `|`. Numerals take the type of the surrounding variables; if the type cannot be inferred (e.g. `theorem foo : 6 ∣ 12`), Lean defaults to `ℕ`.

### 3.2 Primes: "find all primes such that ..." as set equality

```lean
import Mathlib

-- Set-builder over ℕ with Nat.Prime; the right side is a Set ℕ literal.
theorem ex_prime_chain :
    {p : ℕ | p.Prime ∧ (p + 2).Prime ∧ (p + 4).Prime} = {3} := by
  sorry

-- Existence of a prime with a congruence condition.
theorem ex_prime_mod (n : ℕ) : ∃ p : ℕ, n < p ∧ p.Prime ∧ p % 4 = 1 := by
  sorry

-- Statement about a prime p and the field ZMod p: [Fact p.Prime] is required.
theorem ex_fermat_little (p : ℕ) [Fact p.Prime] (a : ZMod p) (ha : a ≠ 0) :
    a ^ (p - 1) = 1 := by
  sorry
```

Explanation: `p.Prime` is `Nat.Prime p`. The instance argument `[Fact p.Prime]` is how Mathlib passes the primality of `p` to typeclass search (needed so `ZMod p` is a `Field`). To construct a `Fact` for a concrete prime: `haveI : Fact (Nat.Prime 13) := ⟨by norm_num⟩`.

### 3.3 "Determine all (x, y) ..." as a set of pairs of integers

```lean
import Mathlib

-- The pattern-matching set-builder {(x, y) : ℤ × ℤ | ...} is supported.
theorem ex_diff_squares :
    {(x, y) : ℤ × ℤ | x ^ 2 - y ^ 2 = 15} =
      {(4, 1), (4, -1), (-4, 1), (-4, -1), (8, 7), (8, -7), (-8, 7), (-8, -7)} := by
  sorry

-- A pair with an order constraint (a ≤ b removes the symmetric duplicates).
theorem ex_ordered_pairs :
    {(a, b) : ℕ × ℕ | 0 < a ∧ a ≤ b ∧ a * b = a + b + 3} = {(2, 5), (3, 3)} := by
  sorry
```

Explanation: `ℤ × ℤ` is a type of pairs; a literal `(4, -1)` is an element. For triples the type is `ℤ × ℤ × ℤ`, which is `ℤ × (ℤ × ℤ)` (right-nested); the pattern `{(a, b, c) : ℤ × ℤ × ℤ | ...}` hides this nesting. Without the pattern syntax you must write `t.1`, `t.2.1`, `t.2.2`.

### 3.4 Counting: `Finset.card`, `Finset.filter`, `Set.ncard`

```lean
import Mathlib

-- Number of n in [1, 100] with ⌊√n⌋ dividing n (Nat.sqrt is the integer square root).
theorem ex_count_sqrt_dvd :
    (Finset.filter (fun n => Nat.sqrt n ∣ n) (Finset.Icc 1 100)).card = 28 := by
  sorry

-- The same count written with Set.ncard (no decidability instance needed).
theorem ex_count_set :
    {n : ℕ | 1 ≤ n ∧ n ≤ 100 ∧ Nat.sqrt n ∣ n}.ncard = 28 := by
  sorry

-- Same count with the `{x ∈ s | p x}` and `#` notations.
open scoped Finset in
theorem ex_count_notation : #{n ∈ Finset.Icc 1 100 | Nat.sqrt n ∣ n} = 28 := by
  sorry
```

Explanation: `Finset.Icc 1 100 : Finset ℕ` is `{1, ..., 100}`. `Finset.filter p s` needs the predicate to be decidable; `Nat.sqrt n ∣ n` is. The answer constant (`28`) is written directly in a "find the number" problem; a common alternative is to state the theorem for an unknown `answer : ℕ := sorry`.

### 3.5 Infinitely many

```lean
import Mathlib

-- Style 1: Set.Infinite.
theorem ex_infinite_set : Set.Infinite {n : ℕ | 0 < n ∧ n ∣ 2 ^ n + 1} := by
  sorry

-- Style 2: unbounded (equivalent, avoids Set.Infinite).
theorem ex_infinite_unbounded : ∀ N : ℕ, ∃ n : ℕ, N < n ∧ n ∣ 2 ^ n + 1 := by
  sorry

-- Infinitely many integer triples, using the pattern-matching set-builder.
theorem ex_infinite_triples :
    Set.Infinite {(x, y, z) : ℤ × ℤ × ℤ | 0 < x ∧ 0 < y ∧ Int.gcd x y = 1 ∧
      PythagoreanTriple x y z} := by
  sorry
```

Explanation: `Set.Infinite s` is `¬ s.Finite`. `Int.gcd x y` is a natural number, so compare to `1 : ℕ` (automatic). `PythagoreanTriple x y z` unfolds to `x * x + y * y = z * z` over `ℤ`.

### 3.5b A Pell-type infinite family

```lean
import Mathlib

theorem ex_pell : Set.Infinite {p : ℤ × ℤ | p.1 ^ 2 - 2 * p.2 ^ 2 = 1} := by
  sorry

-- Using the quadratic integer ring directly.
theorem ex_unit_norm : ∃ z : ℤ√2, z.norm = 1 ∧ z ≠ 1 ∧ z ≠ -1 := by
  sorry
```

### 3.6 Digits and bases

```lean
import Mathlib

-- Nat.digits 10 n is the list of decimal digits, least significant first.
theorem ex_digit_sum :
    {n : ℕ | 0 < n ∧ n = 4 * (Nat.digits 10 n).sum} = {12, 24, 36, 48} := by
  sorry

-- A condition on the digit list itself: every digit of n (in base 10) is 0 or 1.
theorem ex_binary_digits (n : ℕ) (h : ∀ d ∈ Nat.digits 10 n, d = 0 ∨ d = 1) :
    n % 3 = (Nat.digits 10 n).sum % 3 := by
  sorry

-- ofDigits builds a number from digits: here 7 * 100 + 0 * 10 + 5 = 705.
example : Nat.ofDigits 10 [5, 0, 7] = 705 := by
  sorry
```

### 3.7 Congruences: `[MOD]`, `[ZMOD]`, and `ZMod`

```lean
import Mathlib

-- Natural-number congruence: all arguments are ℕ.
theorem ex_modeq (k : ℕ) : 10 ^ k ≡ 1 [MOD 9] := by
  sorry

-- Integer congruence: all arguments are ℤ (also the modulus!).
theorem ex_zmodeq (a b : ℤ) (h : a ≡ b [ZMOD 5]) : a ^ 2 ≡ b ^ 2 [ZMOD 5] := by
  sorry

-- Work in the ring ZMod 7: x ^ 3 only takes the values 0, 1, -1.
theorem ex_cubes_mod_seven (x : ZMod 7) : x ^ 3 = 0 ∨ x ^ 3 = 1 ∨ x ^ 3 = -1 := by
  sorry

-- Casting an integer into ZMod: the cast is written with an ascription.
theorem ex_cast_zmod (a : ℤ) (h : (a : ZMod 9) = 4) : a % 9 = 4 := by
  sorry

-- Remainder form of the same thing.
theorem ex_mod_form (n : ℕ) : (n ^ 2) % 4 = 0 ∨ (n ^ 2) % 4 = 1 := by
  sorry
```

Explanation: `a ≡ b [MOD n]` is `Nat.ModEq n a b`; modulus comes last in the notation but first in the underlying function. `[ZMOD n]` takes `n : ℤ`, so `[ZMOD 5]` is fine (literal), while a natural variable `m` must be cast: `[ZMOD (m : ℤ)]`. To convert between `ZMod` and congruences use `ZMod.intCast_eq_intCast_iff` etc.

### 3.8 gcd, lcm and coprimality

```lean
import Mathlib

theorem ex_coprime (n : ℕ) : Nat.Coprime (n + 1) (2 * n + 1) := by
  sorry

theorem ex_gcd_lcm (a b : ℕ) : Nat.gcd a b * Nat.lcm a b = a * b := by
  sorry

-- Int.gcd returns a natural number even though the inputs are integers.
theorem ex_int_gcd (a b : ℤ) (h : Int.gcd a b = 1) : IsCoprime a b := by
  sorry

-- A condition on the gcd of two differences.
theorem ex_gcd_diff (a b : ℕ) (hab : a < b) (h : Nat.gcd a b = 1) :
    Nat.gcd (b - a) b = 1 := by
  sorry
```

### 3.9 Factorials, binomials, Fibonacci, big operators

```lean
import Mathlib

open scoped Nat

theorem ex_factorial (n : ℕ) : (n + 1)! = (n + 1) * n ! := by
  sorry

-- A sum over a range: ∑ i ∈ Finset.range (n + 1) means i = 0, 1, ..., n.
theorem ex_binomial_sum (n : ℕ) : ∑ k ∈ Finset.range (n + 1), Nat.choose n k = 2 ^ n := by
  sorry

-- A sum over Icc: i = 1, ..., n.  Here the sum is in ℚ: casts are explicit.
theorem ex_telescoping (n : ℕ) :
    ∑ i ∈ Finset.Icc 1 n, (1 : ℚ) / (i * (i + 1)) = n / (n + 1) := by
  sorry

theorem ex_fib_gcd (n : ℕ) : Nat.gcd (Nat.fib n) (Nat.fib (n + 1)) = 1 := by
  sorry

-- A product: ∏ over a Finset.
theorem ex_product (n : ℕ) : ∏ i ∈ Finset.Icc 1 n, i = n ! := by
  sorry

-- p-adic valuation of a factorial.
theorem ex_padic (n : ℕ) (hn : 0 < n) : padicValNat 2 (Nat.factorial n) < n := by
  sorry
```

Explanation: after `open scoped Nat`, `n !` (with a space) or `(n)!` is `Nat.factorial n`; numerals like `5 !` also work. If you are unsure, write `Nat.factorial n`.

### 3.10 Divisors, totient, arithmetic functions, perfect numbers

```lean
import Mathlib

open scoped ArithmeticFunction

theorem ex_divisor_sum : ∑ d ∈ Nat.divisors 28, d = 56 := by
  sorry

theorem ex_num_divisors : (Nat.divisors 36).card = 9 := by
  sorry

theorem ex_perfect : Nat.Perfect 28 := by
  sorry

theorem ex_totient : Nat.totient 36 = 12 := by
  sorry

-- σ k n = ∑ d ∣ n, d ^ k  (scoped notation, ArithmeticFunction.sigma)
theorem ex_sigma (n : ℕ) : σ 1 n = ∑ d ∈ Nat.divisors n, d := by
  sorry

-- Number of divisors being exactly 6, as a set.
theorem ex_six_divisors : {n : ℕ | 0 < n ∧ (Nat.divisors n).card = 6 ∧ n < 30} = {12, 18, 20, 28} := by
  sorry
```

### 3.11 Squares, parity, user-defined predicates

```lean
import Mathlib

-- IsSquare n  means  ∃ r, n = r * r.
theorem ex_square (n : ℕ) : IsSquare (n * (n + 2) + 1) := by
  sorry

-- Odd / Even are predicates on any (semi)ring.
theorem ex_parity (n : ℤ) (h : Odd n) : n ^ 2 % 8 = 1 := by
  sorry

-- A defined predicate: "n is a sum of two integer cubes".
def IsSumOfTwoCubes (n : ℤ) : Prop := ∃ a b : ℤ, n = a ^ 3 + b ^ 3

theorem ex_not_two_cubes (k : ℤ) : ¬ IsSumOfTwoCubes (9 * k + 4) := by
  sorry

-- Using a defined predicate in a set (no decidability needed); 1 = 1^3 + 0^3.
theorem ex_cubes_set : (1 : ℤ) ∈ {n : ℤ | IsSumOfTwoCubes n} := by
  sorry
```

Explanation: for a problem of the form "call n *good* if ...", define a `def ... : Prop` before the theorem and use it as a hypothesis, in a set-builder, or in `¬`. A `Prop`-valued `def` has no `Decidable` instance, so use `Set.ncard`/`Set.Infinite` rather than `Finset.filter`, or write `open Classical in` before the theorem.

### 3.12 Rationals and reals: division and casts

```lean
import Mathlib

-- Division over ℚ: the variables are rationals, a / b is exact division.
theorem ex_rat_ratio (a b : ℚ) (ha : 0 < a) (hb : 0 < b) (h : a / b + b / a = 2) :
    a = b := by
  sorry

-- Mixed naturals and rationals: cast the numerator and denominator.
theorem ex_cast_ratio (a b : ℕ) (hb : 0 < b) (h : (a : ℚ) / b = 3 / 2) : 2 * a = 3 * b := by
  sorry

-- Natural-number division is a different thing (floor division).
theorem ex_nat_div (a b : ℕ) (h : a / b = 3) (hb : 0 < b) : 3 * b ≤ a := by
  sorry
```

### 3.13 Floor, ceiling, square roots

```lean
import Mathlib

-- Floor of a real expression, result in ℤ: note the explicit casts of n to ℝ.
theorem ex_floor_sqrt (n : ℕ) : ⌊Real.sqrt ((n : ℝ) ^ 2 + n)⌋ = (n : ℤ) := by
  sorry

-- The same with the prefix notation √.
theorem ex_floor_sqrt' (n : ℕ) : ⌊√((n : ℝ) ^ 2 + n)⌋ = (n : ℤ) := by
  sorry

-- Nat.floor gives a natural number.
theorem ex_nat_floor (n : ℕ) : ⌊(n : ℝ) / 2⌋₊ = n / 2 := by
  sorry

-- Integer square root.
theorem ex_nat_sqrt (n : ℕ) : Nat.sqrt (n * n + n) = n := by
  sorry

-- A counting statement with a floor of an irrational multiple (parity of ⌊m√2⌋).
theorem ex_floor_count :
    (Finset.filter (fun m : ℕ => Even ⌊(m : ℝ) * √2⌋) (Finset.Icc 1 100)).card = 50 := by
  sorry
```

Explanation: `⌊x⌋` needs `x` in an ordered ring with floor (here `ℝ`) and returns an `ℤ`; the right-hand side therefore needs an integer, hence `(n : ℤ)`. `Even z` for `z : ℤ` is decidable, so `Finset.filter` elaborates; if a condition compared real numbers directly (`x ≤ y` on `ℝ`) you would need `open Classical in` before the theorem.

### 3.14 Functional equations on `ℕ`

```lean
import Mathlib

-- A function on naturals characterised by an identity.
theorem ex_functional (f : ℕ → ℕ) (hf : ∀ n, f (f n) = n + 2) : ∀ n, f n = n + 1 := by
  sorry

-- "Find all functions": set of functions equals a singleton set.
theorem ex_functional_set :
    {f : ℕ → ℕ | ∀ n, f (f n) = n + 2} = {fun n => n + 1} := by
  sorry

-- A function on positive integers: ℕ+ comparisons need no casts, StrictMono is the
-- predicate "strictly increasing".
theorem ex_func_pnat (f : ℕ+ → ℕ+) (hmono : StrictMono f) (hle : ∀ n, f n ≤ n) :
    ∀ n, f n = n := by
  sorry
```

Explanation: `ℕ+` is `PNat`; it has its own order, so `f n ≤ n` needs no coercion. To use `∣` or `+` as natural numbers, coerce first with `(m : ℕ)`; in `(m : ℕ) + n` the `n` is then coerced automatically.

### 3.15 Sequences

```lean
import Mathlib

-- Recursive sequence given by hypotheses (preferred for statements).
theorem ex_recurrence (a : ℕ → ℤ) (h0 : a 0 = 1) (h1 : a 1 = 3)
    (hrec : ∀ n, a (n + 2) = 3 * a (n + 1) - a n) (n : ℕ) :
    a (n + 1) ^ 2 - 3 * a (n + 1) * a n + a n ^ 2 = 1 := by
  sorry

-- Recursive sequence given by a definition.
def myTriangular : ℕ → ℕ
  | 0 => 0
  | (n + 1) => myTriangular n + (n + 1)

theorem ex_triangular (n : ℕ) : 2 * myTriangular n = n * (n + 1) := by
  sorry
```

### 3.16 Tables / grids, finite indexed families

```lean
import Mathlib

-- An n × n table of integers as a function Fin n → Fin n → ℤ.
theorem ex_binary_table (n : ℕ) (a : Fin n → Fin n → ℤ)
    (h01 : ∀ i j, a i j = 0 ∨ a i j = 1)
    (hrow : ∀ i, ∑ j, a i j = 2) :
    ∑ i, ∑ j, a i j = 2 * (n : ℤ) := by
  sorry

-- A finite family of integers indexed by Fin r, pairwise coprime.
theorem ex_family (r : ℕ) (a : Fin r → ℤ) (hcop : Pairwise fun i j => IsCoprime (a i) (a j))
    (d : ℤ) (hd : ∀ i, a i ∣ d) : ∏ i, a i ∣ d := by
  sorry

-- A condition imposed on every pair of indices i < j.
theorem ex_pair_condition (r : ℕ) (m : Fin r → ℤ)
    (h : ∀ i j, i < j → 1 ≤ |m i - m j|) : Function.Injective m := by
  sorry

-- Matrix whose entries are given by a formula; Matrix.transpose is written M.transpose.
theorem ex_matrix_symm (n : ℕ) (M : Matrix (Fin n) (Fin n) ℤ)
    (h : ∀ i j, M i j = (i : ℕ) + (j : ℕ)) : M.transpose = M := by
  sorry
```

Explanation: indices of `Fin n` are `0, ..., n-1`; `∑ j, f j` sums over all of them. For a "row and column" statement, row `i` is `fun j => a i j` and column `k` is `fun i => a i k`. A grid that is *not square* can be `Fin m → Fin n → ℤ`. A sub-range `1 ≤ i ≤ r` can be encoded as `i ∈ Finset.Icc 1 r` with an index function on `ℕ` (`m n : ℕ → ℤ`) instead of `Fin r`.

### 3.17 Absolute value and inequalities

```lean
import Mathlib

theorem ex_abs (x y : ℤ) (h : |x - y| = 1) : Odd (x + y) := by
  sorry

-- Natural subtraction is truncated, so use |a - b| in ℤ or cast first.
theorem ex_abs_nat (a b : ℕ) (h : |(a : ℤ) - b| = 2) : a ≠ b := by
  sorry

-- natAbs gives a natural number: the distance between two naturals, as an element of ℕ.
theorem ex_natabs (a b : ℕ) (h : Int.natAbs ((a : ℤ) - b) = 0) : a = b := by
  sorry
```

### 3.18 Extremal ("maximum possible value") problems

```lean
import Mathlib

-- IsGreatest S m: m ∈ S and m is an upper bound.  Here: largest n with n² ∣ 1000.
theorem ex_greatest : IsGreatest {n : ℕ | n ^ 2 ∣ 1000} 10 := by
  sorry

-- Smallest element.
theorem ex_least : IsLeast {n : ℕ | 0 < n ∧ 12 ∣ n ^ 2} 6 := by
  sorry
```

### 3.19 Quadratic residues, Legendre and Jacobi symbols

```lean
import Mathlib

open scoped NumberTheorySymbols

-- legendreSym p a : ℤ, requires [Fact p.Prime].
theorem ex_legendre (p : ℕ) [Fact p.Prime] (a : ℤ) : legendreSym p (a ^ 2) ≠ -1 := by
  sorry

-- J(a | b) is notation for jacobiSym a b (a : ℤ, b : ℕ).
theorem ex_jacobi (a : ℤ) : J(a ^ 2 | 15) ≠ -1 := by
  sorry

-- Square roots of -1 modulo p, written in ZMod p.
theorem ex_neg_one_square (p : ℕ) [Fact p.Prime] (h : p % 4 = 1) : IsSquare (-1 : ZMod p) := by
  sorry
```

### 3.20 Positive naturals `ℕ+`, Gaussian integers, a "for all" with several types

```lean
import Mathlib

theorem ex_pnat (a b : ℕ+) (h : (a : ℕ) ∣ b) : a ≤ b := by
  sorry

-- Gaussian integers ℤ[i] = ℤ√(-1): the norm of z is z.re ^ 2 + z.im ^ 2.
theorem ex_gaussian (z : GaussianInt) : Zsqrtd.norm z = z.re ^ 2 + z.im ^ 2 := by
  sorry

-- Sum of two squares through primes mod 4 (shape of Nat.eq_sq_add_sq_iff).
theorem ex_two_squares (p : ℕ) (hp : p.Prime) (h : p % 4 = 1) :
    ∃ a b : ℕ, a ^ 2 + b ^ 2 = p := by
  sorry
```

---

## 4. Common Pitfalls & Gotchas

### 4.1 Types and casts

1. **Truncated subtraction on `ℕ`.** `(3 : ℕ) - 5 = 0`. A statement like `a - b ∣ c` with `a b : ℕ` silently changes meaning when `a < b`. Either add the hypothesis `b ≤ a`, or move to integers: `(a : ℤ) - b ∣ c`. `Nat.sub_add_cancel`, `Nat.dist`, `|(a : ℤ) - b|` are the usual remedies.
2. **Natural division.** `7 / 2 = 3` in `ℕ`; `(7 : ℚ) / 2 = 3.5`. For `n ∣ m` write `∣`, not `m / n * n = m`. For exact fractions cast first: `(a : ℚ) / b`, not `((a / b : ℕ) : ℚ)`.
3. **Where the coercion arrow lands.** `((a + b : ℕ) : ℤ)` casts the sum; `(a : ℤ) + b` casts only `a` and then `b` is coerced to match. They are equal by `Nat.cast_add` (`push_cast`), but they are syntactically different, which matters in a statement only for readability.
4. **Numerals and type defaulting.** `∀ x, x ^ 2 ≥ 0` has `x : ℕ` by default; always annotate binders `(x : ℤ)`. In `(n : ℤ) = 2 * k`, `k` is unified to `ℤ`.
5. **`ℤ` vs `ℕ` in "positive integer".** `0 < n` with `n : ℕ` or `n : ℤ`. "Natural number" in an olympiad usually means positive; Lean's `ℕ` includes `0`. Check each problem: write `0 < n` when needed.
6. **Subtypes and `ℕ+`.** `n : ℕ+` is not a natural number; arithmetic goes through `(n : ℕ)`. `(2 : ℕ+)` is fine; `a - b` on `ℕ+` is truncated as well (`1` if not positive).
7. **Exponents.** `x ^ 2` with `x : ℤ` and the literal `2 : ℕ` is `Monoid.npow`. A real exponent `(1 / 3 : ℝ)` is `Real.rpow` and only defined for real bases. For `ℕ`-valued exponents depending on variables, make sure the exponent has type `ℕ` (e.g. `x ^ (n : ℕ)`), otherwise Lean may try to elaborate `^` with `ℝ`.
8. **Integer `/` and `%`.** `(-7 : ℤ) / 2 = -4` and `(-7 : ℤ) % 2 = 1` (Euclidean convention); `Int.tdiv` truncates toward zero, `Int.fdiv` floors. `x % n` is nonnegative for positive `n`.
9. **`Int.gcd` returns `ℕ`.** `Int.gcd a b = 1` is the right comparison; `gcd a b = 1` (root `gcd` on `ℤ`) lives in `ℤ` and is also valid, but the two are different terms.
10. **`ZMod 0 = ℤ`.** `ZMod n` with `n = 0` is just `ℤ`; for statements about residues add `0 < n` or `NeZero n` if needed.
11. **Indices.** `Finset.range n = {0,..,n-1}`, `Finset.Icc 1 n = {1,..,n}`. `Fin n` starts at `0`; a statement with indices `1 ≤ i ≤ r` should use `i ∈ Finset.Icc 1 r` with a function on `ℕ`, or `Fin r` with the convention shifted. `i < j` on `Fin r` is the order on indices.
12. **The type of `Finset.filter`'s predicate.** It requires `DecidablePred`. Use `Set.ncard` of a set, `open Classical`, or rewrite the property with decidable pieces (`∣`, `%`, `=`, `<`, `Nat.Prime`) when you want a `Finset`.
13. **Chained inequalities.** Lean does not chain `a ≤ b ≤ c` in statements (it would parse as `(a ≤ b) ≤ c` and fail to typecheck). Always write `a ≤ b ∧ b ≤ c`; for "strictly increasing" write `a < b ∧ b < c`. (Chains of the form `1 ≤ i ≤ n` in binders are likewise written `1 ≤ i ∧ i ≤ n`, or `i ∈ Finset.Icc 1 n`.)
14. **Tuple types.** Triples are `ℕ × ℕ × ℕ = ℕ × (ℕ × ℕ)`. Quadruples nest further. Use the pattern set-builder `{(a, b, c, d) : ℕ × ℕ × ℕ × ℕ | ...}` to avoid `.2.2.1`. An answer-set literal `{(1, 2, 3), (2, 3, 1)}` must have matching type to the left-hand side.
15. **`Set` of function vs. `∀ f`.** "Find all functions" is either `{f : ℕ → ℕ | P f} = {g}` or `∀ f, P f ↔ f = g`.

### 4.2 Naming and namespaces

1. `Nat.Coprime` (capital C), not `Nat.coprime`. `Nat.Prime` (capital P), not `Nat.prime` (which is the name of unrelated lemmas such as `Nat.prime_two`).
2. `Nat.primeFactorsList` is the list of prime factors (the old `Nat.factors` is gone); `Nat.primeFactors` is a `Finset`.
3. `open Nat` makes `Prime` ambiguous (`Nat.Prime` vs `_root_.Prime`) and `sqrt` ambiguous with `Real.sqrt`/`NNReal.sqrt` when `open Real` too. Use dot notation: `p.Prime`, `n.divisors`, `a.gcd b`.
4. The Mathlib name for the module with digits is `Mathlib.Data.Nat.Digits.Defs` (not `Mathlib.Data.Nat.Digits`). If you only write `import Mathlib` this is irrelevant.
5. `n!` (no space) does **not** parse as factorial: write `n !` or `(n)!` after `open scoped Nat`. Numerals are fine: `5 !`. When in doubt use `Nat.factorial n`.
6. The big operators are `∑ x ∈ s, f x` (membership symbol `∈`), not `∑ x in s, f x` (deprecated). The binder after `∑` must be separated from the body by a comma.
7. `Set.ncard` of an infinite set is `0`; `Nat.card` of an infinite type is `0`. A theorem `S.ncard = k` does not imply finiteness unless `k > 0`.
8. `#s` needs `open scoped Finset` (it is not global); `s.card` always works.
9. `φ` and `σ` are only available after opening the right scope; otherwise write `Nat.totient n`, `ArithmeticFunction.sigma 1 n`. `ω` conflicts with other uses of `ω` as a variable name; avoid naming variables `ω`, `σ`, `φ`, `μ`, `π` once those scopes are open.
10. `Nat.sqrt` is the floor integer square root; `Real.sqrt` is real. `⌊√(m : ℝ)⌋₊ = Nat.sqrt m` is a theorem (`Real.nat_floor_real_sqrt_eq_nat_sqrt`), not a definition.
11. `Nat.digits` lists the digits **least significant first**, so `(Nat.digits 10 n).head!` is the units digit. For base `0` or `1` the output is different from the usual convention (`Nat.digits 1 n` is a list of `n` ones).
12. `Nat.Prime.sq_add_sq` and `legendreSym` need `[Fact p.Prime]`, not `(hp : p.Prime)`. A hypothesis `(hp : p.Prime)` is turned into a `Fact` instance with `haveI := Fact.mk hp`.
13. Local notations in Mathlib (`n#` for primorial, `ℤ[i]` for Gaussian integers) are not exported; use `primorial n` and `GaussianInt`.

### 4.3 Mathematical notation vs. Lean syntax

| Maths | Lean |
|---|---|
| `a \| b` ("a divides b") | `a ∣ b` (U+2223) |
| `a ∤ b` | `¬ a ∣ b` |
| `gcd(a, b) = 1` | `Nat.gcd a b = 1`, `Nat.Coprime a b`, `Int.gcd a b = 1`, `IsCoprime a b` |
| `a ≡ b (mod n)` | `a ≡ b [MOD n]` (ℕ), `a ≡ b [ZMOD n]` (ℤ), `(a : ZMod n) = b` |
| `n!` | `n !` or `(n)!` (after `open scoped Nat`), else `Nat.factorial n` |
| `C(n, k)`, `(n choose k)` | `Nat.choose n k` |
| `⌊x⌋` | `⌊x⌋` (ℤ) or `⌊x⌋₊` (ℕ) |
| `{x}` fractional part | `Int.fract x` |
| `√x` | `√x` or `Real.sqrt x` |
| `\|x\|` | `\|x\|` |
| `a mod b` as a value | `a % b` |
| `⌊a / b⌋` for integers | `a / b` (integer division) |
| `∑_{i=1}^{n} f(i)` | `∑ i ∈ Finset.Icc 1 n, f i` |
| `∏_{i=0}^{n-1} f(i)` | `∏ i ∈ Finset.range n, f i` |
| `∑_{d ∣ n} f(d)` | `∑ d ∈ n.divisors, f d` |
| `∑_{p ≤ n, p prime} f(p)` | `∑ p ∈ Finset.filter Nat.Prime (Finset.Icc 1 n), f p` (or `{p ∈ Finset.Icc 1 n \| p.Prime}`) |
| `p` is prime | `Nat.Prime p` (p : ℕ), `Prime p` (p : ℤ, allows negatives) |
| `n` is a perfect square | `IsSquare n` or `∃ k, n = k ^ 2` |
| `n` is even / odd | `Even n` / `Odd n`, or `n % 2 = 0` / `n % 2 = 1`, or `2 ∣ n` |
| `φ(n)` | `Nat.totient n` / `φ n` |
| `d(n)`, `τ(n)` | `(Nat.divisors n).card` |
| `σ(n)` | `ArithmeticFunction.sigma 1 n` / `σ 1 n` or `∑ d ∈ n.divisors, d` |
| `v_p(n)` | `padicValNat p n` or `n.factorization p` |
| `S(n)` digit sum | `(Nat.digits 10 n).sum` |
| `a_n` sequence | `a : ℕ → ℤ` and `a n` |
| "there are infinitely many n with P" | `Set.Infinite {n : ℕ \| P n}` |
| "the number of n in S such that P" | `(Finset.filter P S).card` or `{n \| n ∈ S ∧ P n}.ncard` |
| "find all n such that P" | `{n \| P n} = {...}` or `∀ n, P n ↔ n ∈ ...` |
| "the maximum possible value of r" | `IsGreatest {r \| P r} m` |
| `a < b < c` | `a < b ∧ b < c` |
| `∃!` | `∃! x, P x` |
| `A ⊆ B` | `A ⊆ B` |
| `a` is a unit | `IsUnit a`, or `a = 1 ∨ a = -1` in `ℤ` |
| Right-angled triangle with sides a, b, c | `a ^ 2 + b ^ 2 = c ^ 2` (or `PythagoreanTriple a b c` over `ℤ`) |

### 4.4 Type class resolution issues

1. `ZMod p` is a `Field` only with `[Fact p.Prime]`; otherwise it is a `CommRing`. Division `a / b` in `ZMod 8` is not what you want; use inverses only after the field instance.
2. `Odd` needs `Semiring` (so it works in `ℕ`, `ℤ`, `ℚ`, `ZMod n`); `Even` needs `Add`. `IsSquare` needs `Mul`; in `ZMod p`, `IsSquare (-1 : ZMod p)` is the standard way to say "−1 is a quadratic residue mod p".
3. `Finset.sum` over `ℕ`-valued terms stays in `ℕ`; to sum in `ℤ` or `ℝ` cast the *summand* `(f i : ℝ)`, not the whole sum, so the statement reads the way you intend (`∑ i ∈ s, (i : ℝ)`), unless you want a cast of the sum.
4. `Int.floor`/`Nat.floor` require `FloorRing`/`FloorSemiring`; fine for `ℚ` and `ℝ`. `⌊(n : ℝ) / 2⌋₊` is the floor of a *real* division; compare with `n / 2` (natural division).
5. `Set.ncard`, `Finset.card`, `Nat.card` all return `ℕ`; `Set.encard` returns `ℕ∞`.
6. `decide`-style evaluation is not needed in a statement, but `Finset.filter` requires the `DecidablePred` instance to be found at elaboration; if you see "failed to synthesize `DecidablePred`" use `open Classical in`.
7. Binary operations in `ℝ` with `ℕ` variables will insert `↑` casts; when you use `(n : ℝ)` consistently the statement is predictable. Avoid `n / 2` when you intend real division: write `(n : ℝ) / 2`.
8. `a ∣ b` for `a b : ℕ+` is defined; but chain relations are easier through `(a : ℕ) ∣ b`.
9. Dependent `Fin n` arithmetic wraps around (mod n). `(i : ℕ)` converts to the underlying natural; `i + j` on `Fin n` is addition mod n; use `(i : ℕ) + j` for the usual sum.
10. Pairwise predicates: `Pairwise (fun i j => P i j)` quantifies over all `i ≠ j` (both orders). For `i < j` write `∀ i j, i < j → P i j`.

### 4.5 Style rules for good statements

- Put every hypothesis as a named argument `(h : ...)`; keep the conclusion short.
- Prefer `∀`/`∃` over implicit variables.
- For "find all" problems state both directions through a set equality, so the answer is part of the statement.
- For numeric answers, put the value inside the statement (or `answer` as a `def`) so that the theorem is checkable.
- If a problem uses a defined concept (faithful, good, special, ...), put a `def ... : Prop` first and reuse it.
- Use `sorry` for proofs in the final statement. Avoid unnecessary `open` lines; qualified names are safer.

---

## 5. Key Files Structure

```
Mathlib/
├── Algebra/
│   ├── BigOperators/
│   │   └── Group/Finset/          (Defs.lean: ∑ ∏ notation; Basic.lean; Lemmas.lean ...)
│   ├── GCDMonoid/                 (Basic.lean, Nat.lean, Finset.lean, Multiset.lean)
│   ├── Group/Even.lean            (IsSquare, Even)
│   ├── Ring/Parity.lean           (Odd, Even in rings)
│   ├── Squarefree/Basic.lean      (Squarefree)
│   └── Order/Floor/               (Defs.lean: ⌊⌋ ⌈⌉ ⌊⌋₊ ⌈⌉₊; Ring.lean; Semiring.lean; Div.lean)
│       (+ Floor.lean that re-exports them)
├── Data/
│   ├── Nat/
│   │   ├── Prime/                 (Defs, Basic, Int, Infinite, Factorial, Pow, Nth)
│   │   ├── GCD/                   (Basic, BigOperators)
│   │   ├── Factorial/             (Basic, BigOperators, DoubleFactorial, SuperFactorial, Cast)
│   │   ├── Choose/                (Basic, Central, Multinomial, Sum, Dvd, Lucas, Vandermonde ...)
│   │   ├── Digits/                (Defs, Div, Lemmas)
│   │   ├── Factorization/         (Defs, Basic, PrimePow, Induction, LCM, Root)
│   │   ├── Fib/                   (Basic, Zeckendorf)
│   │   ├── Factors.lean           (primeFactorsList)
│   │   ├── PrimeFin.lean          (primeFactors)
│   │   ├── ModEq.lean             (a ≡ b [MOD n])
│   │   ├── Totient.lean           (φ)
│   │   ├── Sqrt.lean, Log.lean, Squarefree.lean, Nth.lean, Count.lean
│   │   ├── Size.lean, Bits.lean, Bitwise.lean, Dist.lean, ChineseRemainder.lean
│   ├── Int/
│   │   ├── GCD.lean, ModEq.lean, Sqrt.lean, Log.lean, NatAbs.lean, NatPrime.lean
│   │   └── Cast/, Order/
│   ├── ZMod/                      (Defs.lean, Basic.lean, Coprime.lean, Units.lean, ValMinAbs.lean ...)
│   ├── PNat/                      (Defs.lean, Basic.lean, Prime.lean, Notation.lean ...)
│   ├── Rat/Defs.lean
│   ├── Real/Sqrt.lean             (Real.sqrt, √)
│   ├── Finset/                    (Basic.lean, Card.lean, Interval.lean ...)
│   ├── Set/Card.lean              (Set.ncard, Set.encard)
│   ├── Fintype/Card.lean
│   └── Matrix/Basic.lean
├── NumberTheory/
│   ├── Divisors.lean              (Nat.divisors, properDivisors, Perfect)
│   ├── FactorisationProperties.lean (Abundant, Deficient, Pseudoperfect, Weird)
│   ├── ArithmeticFunction.lean    (σ, ω, Ω, μ, ζ)
│   ├── Padics/PadicVal/           (Defs.lean, Basic.lean: padicValNat ...)
│   ├── LegendreSymbol/            (Basic.lean, JacobiSymbol.lean, QuadraticReciprocity.lean ...)
│   ├── Zsqrtd/                    (Basic.lean: ℤ√d; GaussianInt.lean; QuadraticReciprocity.lean)
│   ├── PythagoreanTriples.lean    (PythagoreanTriple)
│   ├── SumTwoSquares.lean         (Nat.eq_sq_add_sq_iff, Nat.Prime.sq_add_sq)
│   ├── SumFourSquares.lean        (Nat.sum_four_squares)
│   ├── Pell.lean, PellMatiyasevic.lean
│   ├── Wilson.lean, Fermat.lean, FermatPsp.lean, LucasLehmer.lean, LucasPrimality.lean
│   ├── Primorial.lean, PrimeCounting.lean, Bertrand.lean, PrimesCongruentOne.lean
│   ├── Harmonic/Defs.lean, SmoothNumbers.lean, FrobeniusNumber.lean
│   ├── FLT/                       (Basic.lean, Three.lean, Four.lean, MasonStothers.lean, Polynomial.lean)
│   ├── LSeries/PrimesInAP.lean    (Dirichlet's theorem)
│   ├── DiophantineApproximation/, Multiplicity.lean, Dioph.lean
│   └── (analytic/algebraic topics rarely needed for statements: ModularForms, NumberField, ...)
├── RingTheory/
│   ├── Coprime/Basic.lean         (IsCoprime)
│   ├── Multiplicity.lean          (emultiplicity, multiplicity)
│   └── UniqueFactorizationDomain/
├── FieldTheory/Finite/Basic.lean  (Fermat-Euler, Fermat little)
└── Order/Interval/Finset/         (Finset.Icc, Ico, Ioc, Ioo)
```

Quick decision guide for imports and objects:

| Problem talks about | Use |
|---|---|
| "x divides y" | `x ∣ y` |
| "gcd", "coprime", "relatively prime" | `Nat.gcd`/`Int.gcd`/`Nat.Coprime` |
| "prime", "prime factors" | `Nat.Prime`, `Nat.primeFactors`, `Nat.factorization`, `padicValNat` |
| "remainder", "mod n" | `%`, `[MOD n]`, `[ZMOD n]`, `ZMod n` |
| "perfect square", "sum of two squares" | `IsSquare`, `∃ a b, n = a ^ 2 + b ^ 2` |
| "floor", "integer part" | `⌊x⌋`, `⌊x⌋₊`, `Nat.sqrt` |
| "number of divisors / sum of divisors" | `(Nat.divisors n).card`, `∑ d ∈ n.divisors, d`, `σ` |
| "digits", "base b" | `Nat.digits b n`, `Nat.ofDigits b L` |
| "factorial", "binomial", "Fibonacci" | `Nat.factorial`, `Nat.choose`, `Nat.fib` |
| "infinitely many" | `Set.Infinite`, or `∀ N, ∃ n > N, ...` |
| "how many n with ..." | `Finset.card`, `Set.ncard` |
| "all solutions" | set equality with a literal set |
| "maximum / minimum possible value" | `IsGreatest`, `IsLeast` |
| "n × n table / grid" | `Fin n → Fin n → α` or `Matrix (Fin n) (Fin n) α` |
| "r pairs of integers (m_i, n_i)" | `m n : Fin r → ℤ` |
| "function f : ℕ → ℕ" | `f : ℕ → ℕ`, hypotheses `∀ m n, ...` |
| "Pell equation x² − d y² = 1" | integer equation, or `Pell.Solution₁ d` |
| "Pythagorean triple/right triangle sides" | `a ^ 2 + b ^ 2 = c ^ 2`, `PythagoreanTriple` |
