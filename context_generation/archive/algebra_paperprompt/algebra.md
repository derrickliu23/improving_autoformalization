# Lean 4 + Mathlib Cheat Sheet: Formalizing Olympiad **Algebra** Theorem Statements

Target: Lean `v4.22.0-rc3`, Mathlib commit `f858fcc3` (the copy in `mathlib/`). Everything below was checked
against that source tree: module paths, declaration names, argument order, and which notations are global or
scoped.
Scope: only the **statement** of the theorem (no tactics, no proofs). Every proof is `sorry`.

Typical problems: inequalities (AM-GM style, cyclic sums), sums and sequences, polynomials and their roots,
functional equations over `ℝ → ℝ`, floor and fractional part, existence and uniqueness, "find all", "find the value of".

---

## 1. Installation & Import

### 1.1 The one-line header (recommended)

```lean
import Mathlib
```

This pulls in everything below. It is slow to load but is the safest choice: you cannot forget an import.
Only use the fine-grained imports in 1.3 if you must.

### 1.2 Standard header for algebra statements

```lean
import Mathlib

open Polynomial          -- only when the statement involves polynomials: gives `ℝ[X]`, `X`, `C`
```

Other `open`s are optional and can cause ambiguity: `open Nat` (for `n !`), `open Real` (for `π`).
Opening `Finset`, `Nat`, `Real` and `Polynomial` together makes short names like `map`, `sqrt`, `eval`
ambiguous. The examples in §3 therefore use fully qualified names (`Finset.range`, `Real.sqrt`, ...)
and open only `Polynomial`.

Rules of thumb:

| You want to write | Needs | Notes |
|---|---|---|
| `∑ i ∈ Finset.range n, f i`, `∏ i ∈ s, f i` | nothing (global syntax) | Older `open BigOperators` is **not needed** any more. `∑ i in s, f i` still parses but is **deprecated**: write `∈`. |
| `ℝ`, `ℕ`, `ℤ`, `ℚ`, `ℂ` | nothing | |
| `ℝ[X]`, `ℤ[X]` (polynomial rings) | `open Polynomial` | `scoped[Polynomial]` notation. Otherwise write `Polynomial ℝ`. |
| `X`, `C a` (indeterminate, constant polynomial) | `open Polynomial` | Otherwise `Polynomial.X`, `Polynomial.C a`. |
| `⌊x⌋` (`Int.floor`), `⌈x⌉` (`Int.ceil`) | nothing | Value is in `ℤ`. |
| `⌊x⌋₊`, `⌈x⌉₊` (`Nat.floor`, `Nat.ceil`) | nothing | Value is in `ℕ`; negative numbers go to `0`. |
| fractional part `{x}` | **no notation** | Write `Int.fract x`. |
| `n !` or `(n)!` (factorial) | `open Nat` (`scoped` notation) | Safest without `open`: `Nat.factorial n`. |
| `√x` (square root) | nothing (global prefix `Real.sqrt`) | `√x⁻¹` means `√(x⁻¹)`. Always parenthesise: `√(x + 1)`. |
| `π` | `open Real` (scoped) | Otherwise `Real.pi`. |
| `\|x\|` (absolute value) | nothing | No space after the opening bar: `\|x - y\|`. |
| `a ≡ b [MOD n]` (ℕ), `a ≡ b [ZMOD n]` (ℤ) | nothing | `Nat.ModEq`, `Int.ModEq`. |
| `x ^ (1/3 : ℝ)` (real power) | nothing | `Real.rpow`, the exponent must have type `ℝ`. |
| `∃! x, P x` | nothing | unique existence. |
| `a ∣ b` (divides, `\|` typed as `\mid`) | nothing | Not the ASCII bar. |

### 1.3 Fine-grained imports (all paths exist in this Mathlib)

| Topic | Import |
|---|---|
| Real numbers `ℝ`, order, field structure | `Mathlib.Data.Real.Basic` |
| `Real.sqrt`, `√` | `Mathlib.Data.Real.Sqrt` |
| Irrational numbers `Irrational x` | `Mathlib.Data.Real.Irrational` |
| `ℂ`, `Complex.re`, `Complex.im`, `Complex.I` | `Mathlib.Data.Complex.Basic` |
| Real powers `x ^ (y : ℝ)`, `Real.rpow` | `Mathlib.Analysis.SpecialFunctions.Pow.Real` |
| `Real.log`, `Real.logb` | `Mathlib.Analysis.SpecialFunctions.Log.Base` |
| `Real.exp` | `Mathlib.Analysis.SpecialFunctions.Exp` |
| `Real.sin`, `Real.cos`, `Real.pi` | `Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic` |
| Floor and ceiling `⌊x⌋`, `⌈x⌉`, `Int.fract`, `⌊x⌋₊` | `Mathlib.Algebra.Order.Floor` (re-exports `Floor.Defs`, `Floor.Ring`, `Floor.Semiring`) |
| `∑`, `∏` over `Finset` (definitions) | `Mathlib.Algebra.BigOperators.Group.Finset.Defs` |
| `∑`, `∏` and their lemmas | `Mathlib.Algebra.BigOperators.Group.Finset.Basic`, `Mathlib.Algebra.BigOperators.Ring.Finset` |
| `∑ i : Fin n, f i` lemmas | `Mathlib.Algebra.BigOperators.Fin` |
| `Finset.Icc a b`, `Finset.Ico` on `ℕ`/`ℤ` | `Mathlib.Order.Interval.Finset.Defs`, `Mathlib.Order.Interval.Finset.Nat` |
| `Finset`, `Finset.card` | `Mathlib.Data.Finset.Basic`, `Mathlib.Data.Finset.Card` |
| `Set.Infinite`, `Set.Finite` | `Mathlib.Data.Set.Finite.Basic` |
| `Set.ncard`, `Set.encard` | `Mathlib.Data.Set.Card` |
| `IsLeast`, `IsGreatest`, `upperBounds`, `lowerBounds` | `Mathlib.Order.Bounds.Defs`, `Mathlib.Order.Bounds.Basic` |
| `Polynomial` (type, `X`, `C`, `coeff`) | `Mathlib.Algebra.Polynomial.Basic` |
| `Polynomial.eval`, `eval₂`, `map`, `comp`, `IsRoot` | `Mathlib.Algebra.Polynomial.Eval.Defs` |
| `Polynomial.aeval` | `Mathlib.Algebra.Polynomial.AlgebraMap` |
| `Polynomial.degree`, `natDegree` | `Mathlib.Algebra.Polynomial.Degree.Definitions` |
| `Polynomial.roots`, `aroots`, `rootSet`, `nthRoots` | `Mathlib.Algebra.Polynomial.Roots` |
| `Polynomial.derivative` | `Mathlib.Algebra.Polynomial.Derivative` |
| `Polynomial.Monic` | `Mathlib.Algebra.Polynomial.Monic` |
| `Polynomial.Splits` (factorises into linear factors) | `Mathlib.Algebra.Polynomial.Splits` |
| Multivariate polynomials `MvPolynomial` | `Mathlib.Algebra.MvPolynomial.Basic` |
| Quadratic discriminant `discrim a b c` | `Mathlib.Algebra.QuadraticDiscriminant` |
| Geometric sums | `Mathlib.Algebra.GeomSum` |
| Linear recurrences | `Mathlib.Algebra.LinearRecurrence` |
| `Nat.factorial`, `n !` | `Mathlib.Data.Nat.Factorial.Basic` |
| `Nat.choose` | `Mathlib.Data.Nat.Choose.Basic` |
| `Nat.Prime` | `Mathlib.Data.Nat.Prime.Defs` (lemmas: `Mathlib.Data.Nat.Prime.Basic`) |
| `Nat.fib` | `Mathlib.Data.Nat.Fib.Basic` |
| `Nat.digits` | `Mathlib.Data.Nat.Digits.Defs` |
| `Nat.divisors` | `Mathlib.NumberTheory.Divisors` |
| `Int.gcd`, `Nat.gcd`, `gcd`/`lcm` generic | `Mathlib.Data.Int.GCD`, `Mathlib.Data.Nat.GCD.Basic`, `Mathlib.Algebra.GCDMonoid.Basic` |
| `ℕ+` | `Mathlib.Data.PNat.Basic` |
| `ℚ` | `Mathlib.Data.Rat.Defs` |
| Parity `Even`, `Odd` | `Mathlib.Algebra.Ring.Parity` |
| Chebyshev, Cauchy-Schwarz-type, rearrangement (statement side) | `Mathlib.Algebra.Order.Chebyshev`, `Mathlib.Algebra.Order.Rearrangement` |
| AM-GM / Jensen / Hölder style named inequalities | `Mathlib.Analysis.MeanInequalities` |
| Complex polynomials split (`Complex.isAlgClosed`) | `Mathlib.Analysis.Complex.Polynomial.Basic` |

**Do NOT use these (they do not exist in this version)**: `Mathlib.Data.Nat.Digits` (it is now
`Mathlib.Data.Nat.Digits.Defs`), `Mathlib.Data.Set.Finite` (it is now a directory, use `...Finite.Basic`),
`Mathlib.Analysis.SpecialFunctions.Pow.NNRpow` (now `...Pow.NNReal`), `Mathlib.Algebra.ArithMean`.
`Mathlib.Algebra.BigOperators.Basic` is gone too (split into `BigOperators.Group.Finset.*`). If unsure, use `import Mathlib`.

---

## 2. Available Namespaces and Symbols

### 2.1 Number systems and coercions

| Symbol | Meaning |
|---|---|
| `ℕ`, `ℤ`, `ℚ`, `ℝ`, `ℂ` | naturals (from 0), integers, rationals, reals, complex numbers |
| `ℕ+` / `PNat` | positive naturals (rarely needed: prefer `ℕ` with `0 < n`) |
| `(n : ℝ)` | cast ℕ or ℤ to ℝ (`Nat.cast`, `Int.cast`). Written `(n : ℝ)` or `(↑n : ℝ)`. |
| `(x : ℂ)` for `x : ℝ` | `Complex.ofReal` |
| `z.re`, `z.im`, `Complex.I` | real part, imaginary part, `i` (for `z : ℂ`) |
| `Int.toNat`, `Int.natAbs` | ℤ → ℕ |
| `Real.sqrt x`, `√x` | square root; `√x = 0` for `x < 0` |
| `x ^ n` (`n : ℕ`) | natural power (`Monoid.npow`), fine on ℕ, ℤ, ℝ, ℂ, polynomials |
| `x ^ (r : ℝ)` | real power `Real.rpow` (for `x : ℝ`). Negative `x` gives junk values. |
| `x⁻¹`, `a / b` | inverse, division. **`x / 0 = 0` in every field.** |
| `\|x\|`, `abs x` | absolute value |
| `max a b`, `min a b` | |
| `Real.exp`, `Real.log`, `Real.logb b x`, `Real.sin`, `Real.cos`, `Real.pi` | transcendental functions |

Order and relations: `<`, `≤`, `>`, `≥`, `≠`, `=`, `↔`, `∧`, `∨`, `¬`, `→`, `∀`, `∃`, `∃!`.
Positivity: write `0 < x`; also `x ≥ 0`, `0 ≤ x`. Sign shorthand in hypotheses: `(hx : 0 < x)`.

### 2.2 Big operators, ranges, finite sets (`Finset`)

| Notation / function | Meaning |
|---|---|
| `∑ i ∈ s, f i` | `Finset.sum s f` |
| `∏ i ∈ s, f i` | `Finset.prod s f` |
| `∑ i : Fin n, f i` | sum over `Fin n` (`Finset.univ`) |
| `∑ i ∈ s with p i, f i` | sum over `s.filter p` |
| `Finset.range n` | `{0, 1, …, n-1}` |
| `Finset.Icc a b`, `Finset.Ico a b`, `Finset.Ioc a b`, `Finset.Ioo a b` | closed, half-open, open integer intervals (`ℕ`, `ℤ`) |
| `Finset.filter p s` | subset satisfying `p` |
| `Finset.card s`, `s.card` | cardinality |
| `Finset.univ` | all of a `Fintype` |
| `Multiset.sum`, `Multiset.map`, `Multiset.filter`, `Multiset.toFinset`, `Multiset.card`, `Multiset.count` | used with `Polynomial.roots` |
| `Set.Infinite s`, `s.Infinite`, `Set.Finite s`, `Set.ncard s`, `Set.encard s` | size of sets |
| `{x : ℝ \| P x}`, `{(x, y) : ℝ × ℝ \| P x y}` (set-builder), `Set.range f`, `f '' s`, `f ⁻¹' s` | |

Conventions:
* `∑ i ∈ Finset.Icc 1 n, f i` is `f 1 + … + f n`.
* `∑ i ∈ Finset.range n, f i` is `f 0 + … + f (n-1)`.
* Odd terms `a₁ + a₃ + … + a_{2n-1}`: `∑ i ∈ Finset.range n, a (2 * i + 1)`.
* Even terms `a₂ + a₄ + … + a_{2n}`: `∑ i ∈ Finset.range n, a (2 * i + 2)`.
* "…" in a sum such as `1/2 + 2/3 + ⋯ + n/(n+1)` is a `Finset.Icc 1 n` sum with a general term.

### 2.3 Floor, ceiling, fractional part

| Math | Lean | Type of result |
|---|---|---|
| `[a]` = greatest integer ≤ a | `⌊a⌋` (`Int.floor a`) | `ℤ` |
| smallest integer ≥ a | `⌈a⌉` (`Int.ceil a`) | `ℤ` |
| `{a}` = a − [a] | `Int.fract a` | same type as `a` (`ℝ`) |
| natural floor | `⌊a⌋₊` (`Nat.floor a`) | `ℕ` |
| natural ceiling | `⌈a⌉₊` (`Nat.ceil a`) | `ℕ` |

`Int.fract a = a - ⌊a⌋`, so `0 ≤ Int.fract a < 1`. For `a = -3.4`, `Int.fract a = 0.6`, matching the usual convention.
Floors need a `FloorRing` instance. `ℝ` and `ℚ` have it.

### 2.4 Polynomials (`open Polynomial`)

| Lean | Meaning |
|---|---|
| `ℝ[X]`, `ℤ[X]`, `ℂ[X]`, `R[X]` | polynomial ring (`Polynomial R`) |
| `X` | the indeterminate |
| `C a` | constant polynomial `a` (so `a x² + b x + c` is `C a * X ^ 2 + C b * X + C c`) |
| numerals `8 * X ^ 4` | numerals are polynomials automatically: `8 * X ^ 4` is fine |
| `Polynomial.eval x p`, `p.eval x` | value `p(x)`. **Argument order is `eval x p`**. |
| `Polynomial.aeval x p` | evaluate `p : R[X]` at `x : A` in an `R`-algebra `A` (`ℝ[X]` at `z : ℂ`, `ℤ[X]` at `x : ℝ`) |
| `Polynomial.eval₂ f x p` | evaluate after mapping coefficients by `f` |
| `p.map f` | apply ring hom to coefficients, e.g. `p.map (Int.castRingHom ℝ) : ℝ[X]` for `p : ℤ[X]` |
| `p.comp q` | `p(q(x))` |
| `p.IsRoot a` | `p.eval a = 0` |
| `p.roots` | `Multiset R` of roots **in the coefficient ring** `R` (with multiplicity). For `p : ℤ[X]` these are integer roots only. |
| `p.aroots S` | `Multiset S`: roots of `p : R[X]` in an `R`-algebra `S` (e.g. `p.aroots ℂ` for `p : ℤ[X]` or `ℝ[X]`) |
| `p.rootSet S` | `Set S` of distinct roots in `S` |
| `Polynomial.nthRoots n a` | `Multiset R`: the `n`-th roots of `a` (roots of `X ^ n - C a`) |
| `p.degree` (`WithBot ℕ`), `p.natDegree` (`ℕ`) | degree |
| `p.coeff k` | coefficient of `X ^ k` |
| `p.leadingCoeff`, `p.Monic` | leading coeff., monic |
| `Polynomial.derivative p` | `p'` |
| `Polynomial.Splits i p` (e.g. `Polynomial.Splits (RingHom.id ℝ) p`) | `p` splits into linear factors over the target field (the ring hom `i` comes **first**) |
| `Polynomial.monomial n a` | `a X^n` |
| `Polynomial.cyclotomic n R`, `Polynomial.Chebyshev.T R n` (`n : ℤ`), `ascPochhammer R n` | special families (rarely needed) |
| `MvPolynomial σ R` | multivariable polynomials (rarely needed; plain variables `x y z : ℝ` are usually enough) |
| `discrim a b c` | `b ^ 2 - 4 * a * c` (`Mathlib.Algebra.QuadraticDiscriminant`) |

Key membership facts (useful to know *what the statement means*): `x ∈ p.roots ↔ p ≠ 0 ∧ p.IsRoot x`,
`p.IsRoot x ↔ p.eval x = 0`.

### 2.5 Divisibility, gcd, primes, factorial, parity

| Lean | Meaning |
|---|---|
| `a ∣ b` | divides (type `\mid`) |
| `Nat.gcd a b : ℕ`, `Nat.lcm a b` | |
| `Int.gcd (a b : ℤ) : ℕ`, `Int.lcm` | gcd of integers, returned as a `ℕ` |
| `gcd a b`, `lcm a b` | generic `GCDMonoid` versions (ℤ ↦ `ℤ`, polynomials over a field too) |
| `Nat.Prime p`, `Prime p` | primality (use `Nat.Prime` for naturals) |
| `Nat.factorial n`, `(n)!`, `n !` | factorial (the notation needs `open Nat`) |
| `Nat.choose n k` | binomial coefficient |
| `Nat.fib n` | Fibonacci |
| `Nat.digits b n` | digit list |
| `Nat.divisors n`, `Nat.totient n` | |
| `a % b`, `a / b` on `ℕ`/`ℤ` | remainder, **floor** division |
| `Even n`, `Odd n` | parity |
| `IsSquare n` | is a perfect square |
| `Squarefree n` | |
| `a ≡ b [MOD n]`, `a ≡ b [ZMOD n]` | congruences |

### 2.6 Functions, extremal statements, answers

| Pattern | Lean |
|---|---|
| function on reals | `f : ℝ → ℝ`, `f : ℕ → ℝ`, two-variable `f : ℕ → ℝ → ℝ` |
| "for all x, y in ℝ" | `∀ x y : ℝ, …` |
| injective / surjective / bijective | `Function.Injective f`, `Function.Surjective f`, `Function.Bijective f` |
| composition | `f ∘ g`, `(f ∘ g) x` |
| constant, identity | `fun _ => c`, `fun x => x`, `id` |
| the least / greatest value | `IsLeast S m`, `IsGreatest S M` where `S : Set ℝ` |
| sets of solutions | `{(x, y) : ℝ × ℝ \| …} = {(1, 1/2)}` |
| set of functions | `{f : ℝ → ℝ \| ∀ x y, …} = {fun _ => 0, fun x => x}` |
| unique existence | `∃! p : ℕ × ℕ, …` (pairs `p.1`, `p.2`) |
| infinitely many | `{a : ℝ \| …}.Infinite` or `Set.Infinite {a : ℝ \| …}` |
| `sqrt`-type bounds | `Real.sqrt x`, `√x` |

### 2.7 Common patterns for olympiad algebra phrases

| English | Lean |
|---|---|
| "a, b, c positive reals" | `(a b c : ℝ) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c)` |
| "n > 1 natural number" | `(n : ℕ) (hn : 1 < n)` (or `2 ≤ n`) |
| "positive integers" | `(a b : ℕ) (ha : 0 < a) (hb : 0 < b)` or `(a b : ℤ)` with `0 < a` |
| "non-zero real numbers" | `(a b c : ℝ) (ha : a ≠ 0) …` |
| "a = b = c" | `a = b ∧ b = c` |
| "x, y, z distinct" | `x ≠ y ∧ y ≠ z ∧ z ≠ x` |
| "a ≤ x < y < z ≤ c" | `a ≤ x ∧ x < y ∧ y < z ∧ z ≤ c` |
| "a, b, c are the sides of a triangle" | `a + b > c ∧ b + c > a ∧ c + a > b` (with `0 < a`, `0 < b`, `0 < c`) |
| "Can a, b, c be the sides of a triangle?" (answer: no) | `¬ (a + b > c ∧ b + c > a ∧ c + a > b)` |
| "P(α) = Q(α) = R(α)" | `P.eval α = Q.eval α ∧ Q.eval α = R.eval α` |
| "α is a root of p" | `p.eval α = 0` or `p.IsRoot α` |
| "the roots of g are the squares of the roots of f" | `g.aroots ℂ = (f.aroots ℂ).map (fun r => r ^ 2)` |
| "the roots of P are the reciprocals of the roots of Q" | `P.aroots ℂ = (Q.aroots ℂ).map (fun r => r⁻¹)` |
| "non-real root" | `∃ z : ℂ, z.im ≠ 0 ∧ Polynomial.aeval z P = 0` |
| "sum of non-real roots" | `((P.aroots ℂ).filter (fun z => z.im ≠ 0)).sum` |
| "arithmetic progression with common difference d" | `∀ i, a (i + 1) = a i + d` (`a : ℕ → ℝ`) |
| "geometric progression ratio r" | `∀ i, a (i + 1) = r * a i` |
| "recursively defined sequence" | hypotheses `h0 : f 0 = …`, `h1 : f 1 = …`, `hrec : ∀ n, …` |
| "polynomial with integer coefficients" | `∃ p : Polynomial ℤ, ∀ x : ℝ, f x = Polynomial.aeval x p` |
| "is an integer" | `∃ k : ℤ, a = k` |
| "is not an integer" | `¬ ∃ k : ℤ, a = k` (or `∀ k : ℤ, a ≠ k`) |
| "m is a product of two integers both larger than K" | `∃ p q : ℕ, p * q = m ∧ K < p ∧ K < q` |
| "find the value of E" | state `E = (value)` as the conclusion |
| "find all x such that P x" | `{x \| P x} = {answer set}` |
| "find all functions" | `{f : ℝ → ℝ \| ∀ x y, …} = {answer functions}` |
| "express d in terms of x, y, z, n" | conclusion `d = (formula)` |
| "(a) … and (b) …" | one theorem per part (or `∧`) |
| "for every real a the equation has …" | `∀ a : ℝ, ∃ z : ℂ, …` |

Answer values you do not know: use `sorry` as the value, or define an `abbrev`:

```lean
abbrev answer : ℝ := sorry
```

---

## 3. Minimal Usage Examples

Every example is a **complete** file: it starts with `import Mathlib` (plus `open Polynomial` when it uses
`ℝ[X]`, `X` or `C`) and its proof is `sorry`. Several theorems in one block share the block's header.
Do not leave out the type ascriptions: Lean needs them (see §4).

### 3.1 Sum inequality with a cast: `1/2 < ∑ k/(n²+k) < 1/2 + 1/(2n)`

```lean
import Mathlib

theorem sum_bounds (n : ℕ) (hn : 1 < n) :
    (1 : ℝ) / 2 < (∑ k ∈ Finset.Icc 1 n, (k : ℝ) / ((n : ℝ) ^ 2 + k)) ∧
    (∑ k ∈ Finset.Icc 1 n, (k : ℝ) / ((n : ℝ) ^ 2 + k)) < 1 / 2 + 1 / (2 * (n : ℝ)) := by
  sorry
```

* `n : ℕ` but the fractions live in `ℝ`, so every use of `k` and `n` inside a fraction is cast `(k : ℝ)`.
* `(1 : ℝ) / 2` and **not** `1 / 2`: with natural literals `1 / 2 = 0`.
* The sum is parenthesised. The body of `∑` stops before `+`/`<`/`∧`.

### 3.2 Positive reals, two hypotheses, conjunction conclusion

```lean
import Mathlib

theorem cubic_ineq_a (x y : ℝ) (hx : 0 < x) (hy : 0 < y) (h : y ^ 3 + y ≤ x - x ^ 3) :
    y < x ∧ x < 1 := by
  sorry

theorem cubic_ineq_b (x y : ℝ) (hx : 0 < x) (hy : 0 < y) (h : y ^ 3 + y ≤ x - x ^ 3) :
    x ^ 2 + y ^ 2 < 1 := by
  sorry
```

### 3.3 Cyclic fractions with a constraint, and denominators that must not vanish

```lean
import Mathlib

theorem frac_ineq (a b c : ℝ) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) :
    (a ^ 2 + 1) / (b + c) + (b ^ 2 + 1) / (c + a) + (c ^ 2 + 1) / (a + b) ≥ 3 := by
  sorry

theorem abc_le_eighth (a b c : ℝ) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c)
    (h : a / (1 + b) + b / (1 + c) + c / (1 + a) = 1) :
    a * b * c ≤ 1 / 8 := by
  sorry

theorem lagrange_cyclic (a b c : ℝ) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (habc : a * b * c = 1)
    (hab : a ≠ b) (hbc : b ≠ c) (hca : c ≠ a) :
    a ^ 3 / ((a - b) * (a - c)) + b ^ 3 / ((b - c) * (b - a)) + c ^ 3 / ((c - a) * (c - b)) ≥ 3 := by
  sorry
```

Division by zero is `0` in Lean, so add `a ≠ b` etc. when the original problem implicitly needs distinct values.

### 3.4 Plain equations / identities in real variables

```lean
import Mathlib

theorem eq_to_ineq (x y z : ℝ) (h : x ^ 2 + y ^ 2 + z ^ 2 - 2 * x * y * z = 1) :
    (1 + x) * (1 + y) * (1 + z) ≤ 4 + 4 * x * y * z := by
  sorry

theorem four_vars (a b c x y z : ℝ) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c)
    (hx : 0 < x) (hy : 0 < y) (hz : 0 < z)
    (hsum : a + b + c = x + y + z) (hprod : a * b * c = x * y * z)
    (h1 : a ≤ x) (h2 : x < y) (h3 : y < z) (h4 : z ≤ c) (h5 : a < b) (h6 : b < c) :
    a = x ∧ b = y ∧ c = z := by
  sorry

theorem polyineq (x y : ℝ) (hx : 0 < x) (hy : 0 < y) :
    4 * x ^ 4 + 4 * y ^ 3 + 5 * x ^ 2 + y + 1 ≥ 12 * x * y := by
  sorry
```

### 3.5 "Find all": set equality as the answer

```lean
import Mathlib

theorem find_pairs :
    {p : ℝ × ℝ | p.1 ^ 2 + 2 * p.2 ^ 2 + 1 / 2 ≤ p.1 * (2 * p.2 + 1)} = {(1, 1 / 2)} := by
  sorry
```

`p.1` and `p.2` are the components. `{(1, 1 / 2)}` is a one-element `Set (ℝ × ℝ)` (the expected type fixes the numerals to `ℝ`).
`1 / 2` is real here because the expected type of the pair is `ℝ × ℝ`.

### 3.6 Functional equations

(The answer sets shown are the known solutions, included only to illustrate the shape. If you are not sure of the answer, use the placeholder pattern right below.)

```lean
import Mathlib

theorem func_eq_1 :
    {f : ℝ → ℝ | ∀ x y z : ℝ, f (x ^ 2 + y * f z) = x * f x + z * f y} =
      {fun _ => 0, fun x => x} := by
  sorry

theorem func_eq_2 :
    {f : ℝ → ℝ | ∀ x y : ℝ, f (x + y) * f (x - y) = (f x + f y) ^ 2 - 4 * x ^ 2 * f y} =
      {fun _ => 0, fun x => x ^ 2} := by
  sorry
```

If you do not want to commit to the answer, quantify over a placeholder:

```lean
import Mathlib

abbrev solution_set : Set (ℝ → ℝ) := sorry

theorem func_eq_1' :
    {f : ℝ → ℝ | ∀ x y z : ℝ, f (x ^ 2 + y * f z) = x * f x + z * f y} = solution_set := by
  sorry
```

### 3.7 Polynomials: evaluation, equal values at a point

```lean
import Mathlib
open Polynomial

theorem three_quadratics (a b c α : ℝ) (ha : a ≠ 0) (hb : b ≠ 0) (hc : c ≠ 0)
    (P₁ P₂ P₃ : ℝ[X])
    (hP₁ : P₁ = C a * X ^ 2 - C b * X - C c)
    (hP₂ : P₂ = C b * X ^ 2 - C c * X - C a)
    (hP₃ : P₃ = C c * X ^ 2 - C a * X - C b)
    (hα : P₁.eval α = P₂.eval α ∧ P₂.eval α = P₃.eval α) :
    a = b ∧ b = c := by
  sorry
```

* `open Polynomial` is required for `ℝ[X]`, `X`, `C`.
* Introduce the polynomials as variables with defining hypotheses (`hP₁ : P₁ = …`). This is cleaner than `let`.
* Without polynomials, one can write the same statement directly: `a * α ^ 2 - b * α - c = b * α ^ 2 - c * α - a ∧ …`.

### 3.8 Roots over ℂ: "roots of g are the squares of the roots of f"

```lean
import Mathlib
open Polynomial

theorem root_squares (a b c : ℤ) (hc : c ≠ 0) (f g : ℤ[X])
    (hf : f = X ^ 3 + C a * X ^ 2 + C b * X + C c)
    (hg : g = X ^ 3 + C b * X ^ 2 + C c * X + C a)
    (h1 : f.eval 1 = 0)
    (h2 : g.aroots ℂ = (f.aroots ℂ).map (fun r => r ^ 2)) :
    a ^ 2013 + b ^ 2013 + c ^ 2013 = -1 := by
  sorry
```

* `f.aroots ℂ : Multiset ℂ` is the multiset of complex roots with multiplicity. `Multiset.map` applies a function to each root.
* The value `-1` was derived by hand (`a = -1, b = 1, c = -1`). When unsure of an answer use a placeholder `sorry`/`abbrev`.
* Plain `f.roots` would only return the integer roots (roots in `ℤ`), which is wrong for this problem.

### 3.9 Reciprocal roots and a gcd of values at `2013! + 1`

```lean
import Mathlib
open Polynomial

theorem reciprocal_roots_gcd (a b : ℝ) (P Q : ℝ[X])
    (hP : P = X ^ 3 + C a * X ^ 2 + C b)
    (hQ : Q = X ^ 3 + C b * X + C a)
    (h : P.aroots ℂ = (Q.aroots ℂ).map (fun r => r⁻¹)) :
    ∃ m n : ℤ, P.eval ((Nat.factorial 2013 : ℝ) + 1) = m ∧
               Q.eval ((Nat.factorial 2013 : ℝ) + 1) = n ∧
               Int.gcd m n = 3 := by
  sorry
```

* `Int.gcd : ℤ → ℤ → ℕ`, so the right-hand side `3` is a natural number.
* The reals `P(2013!+1)` are claimed to be integers `m`, `n` (an `∃` over `ℤ`, with `(m : ℝ)` coercion inserted automatically).
* `(Nat.factorial 2013 : ℝ)` is a cast of a natural number. `2013 !` with `open Nat` also works: `((2013)! : ℝ)`.

### 3.10 Non-real roots

```lean
import Mathlib
open Polynomial

theorem has_nonreal_root (a : ℝ) (P : ℝ[X])
    (hP : P = 8 * X ^ 4 - 16 * X ^ 3 + 16 * X ^ 2 - 8 * X + C a) :
    ∃ z : ℂ, z.im ≠ 0 ∧ Polynomial.aeval z P = 0 := by
  sorry

/-- The sum of the non-real complex roots (with multiplicity) of a real polynomial. -/
noncomputable def nonRealRootSum (P : ℝ[X]) : ℂ :=
  ((P.aroots ℂ).filter (fun z => z.im ≠ 0)).sum
```

`Polynomial.aeval z P` evaluates the *real* polynomial `P` at the complex number `z`.
`Polynomial.eval z P` would not typecheck (the coefficients are real, `z` is complex).
A statement about the sum then reads `nonRealRootSum P = answer` (e.g. under hypothesis `hP`).

### 3.11 Floor and fractional part

```lean
import Mathlib

theorem floor_alpha (α : ℝ) (h : α ^ 5 - α ^ 3 + α - 2 = 0) :
    ⌊α ^ 6⌋ = 3 := by
  sorry

theorem infinitely_many_a :
    Set.Infinite {a : ℝ | 0 < a ∧ (¬ ∃ k : ℤ, a = k) ∧ ∃ m : ℤ, a * (a - 3 * Int.fract a) = m} := by
  sorry
```

* `⌊α ^ 6⌋ : ℤ`, and `3 : ℤ` is inferred.
* `{a}` is `Int.fract a`. Do not write `{a}`: that is set notation.
* `∃ k : ℤ, a = k` has an automatic cast `(k : ℝ)`.

### 3.12 Existence with product of two big integers, ℕ arithmetic

```lean
import Mathlib

theorem big_product :
    ∃ p q : ℕ, 0 < p ∧ 0 < q ∧ 2009 ^ 182 < p ∧ 2009 ^ 182 < q ∧ 3 ^ 2008 + 4 ^ 2009 = p * q := by
  sorry
```

Everything is in `ℕ` (no subtraction or division), so there are no surprises. Lean does not evaluate these numbers unless a tactic forces it.

### 3.13 Unique existence of a pair (ordering numbers via a formula)

```lean
import Mathlib

theorem unique_pair (n : ℕ) (hn : 0 < n) :
    ∃! p : ℕ × ℕ, 0 < p.1 ∧ 0 < p.2 ∧
      (n : ℝ) = 1 / 2 * ((p.1 : ℝ) + p.2 - 1) * ((p.1 : ℝ) + p.2 - 2) + p.1 := by
  sorry
```

The equation is stated in `ℝ` on purpose: `(a + b - 1) * (a + b - 2) / 2` in `ℕ` would use truncating division and truncating subtraction.
Alternative in `ℕ`: `2 * n = (p.1 + p.2 - 1) * (p.1 + p.2 - 2) + 2 * p.1`. This is valid since `p.1 + p.2 ≥ 2`.

### 3.14 Sequences: arithmetic progression, "express d in terms of …"

```lean
import Mathlib

theorem ap_common_difference (n : ℕ) (hn : 0 < n) (a : ℕ → ℝ) (d x y z : ℝ)
    (hpos : ∀ i, 1 ≤ i → i ≤ 2 * n → 0 < a i)
    (hap : ∀ i, 1 ≤ i → i < 2 * n → a (i + 1) = a i + d)
    (hx : ∑ i ∈ Finset.range n, (a (2 * i + 1)) ^ 2 = x)
    (hy : ∑ i ∈ Finset.range n, (a (2 * i + 2)) ^ 2 = y)
    (hz : a n + a (n + 1) = z) :
    d = (y - x) / (n * z) := by
  sorry
```

* The sequence is `a : ℕ → ℝ`, indexed from 1 by convention (`a 0` is unused).
* `a 1 + a 3 + … + a (2n-1)` is `∑ i ∈ Finset.range n, a (2 * i + 1)`. `a 2 + a 4 + … + a (2n)` is `∑ i ∈ Finset.range n, a (2 * i + 2)`.
* `(n * z)` coerces `n` to `ℝ` automatically because `z : ℝ`.
* Alternative: `a : ℕ → ℝ` with `∀ i, a (i + 1) = a i + d` (an infinite progression), when only the first `2n` terms matter.
* Mathlib has **no** definition of "arithmetic progression of reals" usable here, so state the recurrence directly.

### 3.15 Recursively defined functions, "is a polynomial with integer coefficients"

```lean
import Mathlib

theorem recursive_polys (f : ℕ → ℝ → ℝ)
    (h0 : ∀ x, f 0 x = 1)
    (h1 : ∀ x, f 1 x = x)
    (hrec : ∀ n x, (f (n + 1) x) ^ 2 - 1 = f (n + 2) x * f n x) :
    ∀ n, ∃ p : Polynomial ℤ, ∀ x : ℝ, f n x = Polynomial.aeval x p := by
  sorry
```

* `f : ℕ → ℝ → ℝ`: `f n x` is `f_n(x)`. The recurrence for `n ≥ 1` is shifted to avoid `n - 1`: replace `n` by `n+1`.
* `Polynomial.aeval x p` evaluates an **integer** polynomial `p` at the real `x`. Equivalent: `(p.map (Int.castRingHom ℝ)).eval x`.
* The relation `f_n² − 1 = f_{n+1} f_{n-1}` is multiplicative (no division), so no extra non-vanishing hypotheses are needed.

### 3.16 Sides of a triangle? (yes/no questions)

```lean
import Mathlib

theorem not_a_triangle (a b c : ℝ) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c)
    (h : a ^ 2 + 5 * b ^ 2 + 4 * c ^ 2 - 4 * a * b - 4 * b * c = 0) :
    ¬ (a + b > c ∧ b + c > a ∧ c + a > b) := by
  sorry
```

The answer ("No") is built into the statement. `a, b, c` form a triangle iff all three strict triangle inequalities hold.
For a "yes" answer, drop the `¬`.

### 3.17 Value of an expression ("find the value")

```lean
import Mathlib

theorem expr_value (x y : ℝ) (hx : 0 < x) (hy : 0 < y) (h : x + y = 2) (h2 : x * y = 1) :
    x ^ 2 + y ^ 2 = 2 := by
  sorry
```

"Find X" becomes `X = value`. If the value is not known, define `abbrev answer : ℝ := sorry` and use `= answer`.

### 3.18 Extremal statement: least / greatest value

```lean
import Mathlib

theorem least_value :
    IsLeast {t : ℝ | ∃ x y : ℝ, 0 < x ∧ 0 < y ∧ x * y = 1 ∧ t = x + y} 2 := by
  sorry
```

`IsLeast S m` means `m ∈ S ∧ m ∈ lowerBounds S`. `IsGreatest` is the dual.

### 3.19 Cardinality of solution sets

```lean
import Mathlib

theorem number_of_solutions :
    {x : ℝ | x ^ 2 - 3 * x + 2 = 0}.ncard = 2 := by
  sorry
```

`Set.ncard` returns `0` for infinite sets (a classic trap): pair it with `.Finite` if the problem is about finiteness.

---

## 4. Common Pitfalls & Gotchas

### 4.1 Casting and division

1. **Natural-number division truncates.** `(1 : ℕ) / 2 = 0`. Write `(1 : ℝ) / 2` or put a variable of type `ℝ` in the expression.
2. **Natural subtraction truncates.** `(2 : ℕ) - 3 = 0`. Prefer `n + 1` shifts (`f (n + 2) * f n`), or cast to `ℤ`/`ℝ` before subtracting: `(n : ℝ) - 1`.
3. **Casts must be explicit** for variables, not for literals. `(n : ℝ)` where `n : ℕ`. A numeral such as `2` or `3` adapts to the expected type.
4. **Order of elaboration**: in `(n : ℝ) / 2 + n` the second `n` is cast automatically (the expected type is `ℝ`). But `((n / 2 : ℕ) : ℝ)` first divides in ℕ. Put the type ascription on the *innermost* thing: `(n : ℝ) / 2`.
5. `x / 0 = 0`, `0⁻¹ = 0`, `Real.sqrt (-1) = 0`, `Real.log 0 = 0`, `x ^ (r : ℝ)` for negative `x` is junk. Add hypotheses (`x ≠ 0`, `0 < x`) whenever the English problem needs them.
6. **Powers**: `x ^ 2` with `2 : ℕ` is the default (and what you want). For real exponents write `x ^ (1 / 3 : ℝ)`. `x ^ (1 / 3)` with a bare `1 / 3` is a **natural** division, hence `x ^ 0`.
7. `2013 !` vs `Nat.factorial 2013`: the notation needs `open Nat`. In a real context cast it: `((Nat.factorial 2013 : ℕ) : ℝ)` or `(Nat.factorial 2013 : ℝ)`.
8. Floor/ceil on `ℝ` return `ℤ`. Compare with integer literals directly (`⌊x⌋ = 3`); cast the floor if you mix with reals: `(⌊x⌋ : ℝ) ≤ x`.
9. `Int.gcd : ℤ → ℤ → ℕ`: the result is a `ℕ`, do not compare it to an `ℤ` variable without a cast.

### 4.2 Notation vs Lean syntax

| Math | Wrong | Right |
|---|---|---|
| `a² + b²` | `a² + b²` or `a^{2}` (Unicode superscripts and braces are not Lean syntax) | `a ^ 2 + b ^ 2` |
| `2ab` | `2ab` | `2 * a * b` (no implicit multiplication) |
| `1/2 + 1/(2n)` | `1/2 + 1/2n` | `1 / 2 + 1 / (2 * n)` |
| `a₁, a₂, …, a_n` | `a₁ a₂ …` | one sequence `a : ℕ → ℝ`, terms `a 1`, `a 2`, … (function application has no parentheses: `a (i + 1)`) |
| `P₁(x)` | `P₁(x)` | `P₁.eval x` (polynomial) or `P₁ x` (function) |
| `f(x² + y f(z))` | `f(x^2 + y f(z))` | `f (x ^ 2 + y * f z)` |
| `{a}` fractional part | `{a}` | `Int.fract a` |
| `[a]` greatest integer | `[a]` | `⌊a⌋` |
| `∑_{k=1}^n k` | `∑ k=1 to n` | `∑ k ∈ Finset.Icc 1 n, k` |
| `∑ ... + ...` | `∑ k ∈ s, f k + g` | The sum body stops before `+`: this is `(∑ k ∈ s, f k) + g`. Parenthesise: `∑ k ∈ s, (f k + g)`. |
| `x ≥ y` | | works (`≥` is notation for `y ≤ x`), but `≤`/`<` are preferred |
| `a = b = c` | `a = b = c` | `a = b ∧ b = c` |
| `a < b < c` | `a < b < c` | Lean has **no** chained comparisons (it would read `(a < b) < c`, a type error). Write `a < b ∧ b < c` |
| `x ∈ ℝ` | `x ∈ ℝ` | declare `(x : ℝ)` |
| "∀ x ∈ ℝ" | | `∀ x : ℝ, …` |
| `\|x\|` | `\| x \|` | `\|x\|` (no spaces inside) |
| `5!` | `5!` or `n!` | `(5)!` with `open Nat`; `n !` with a space; or `Nat.factorial n` |
| `√x` | `√x + 1` | means `(√x) + 1`: parenthesise `√(x + 1)` |
| `∃ a, b` | `∃ a, b, …` | `∃ a b : ℕ, …` |
| `3^{2008}` | | `3 ^ 2008` |

### 4.3 Type class and elaboration issues

* **Polynomial evaluation argument order:** `Polynomial.eval x p` (point first). With dot notation `p.eval x`.
* **`eval` vs `aeval`:** `eval` only evaluates in the coefficient ring. To evaluate `p : ℝ[X]` at a complex number, or `p : ℤ[X]` at a real number, use `Polynomial.aeval z p`.
* **`roots` vs `aroots`/`rootSet`:** `p.roots` only has roots in the coefficient ring (`p : ℤ[X]` ⟹ integer roots). For roots in `ℝ` or `ℂ` of an integer polynomial use `p.aroots ℝ`, `p.aroots ℂ` (multiset with multiplicity) or `p.rootSet ℂ` (set, no multiplicity). For `p : ℝ[X]` over the reals, `p.roots : Multiset ℝ`.
* **Multiset filtering needs decidability.** `Multiset.filter (fun z => z.im ≠ 0)` works because `ℝ` has a classical `DecidableEq` instance. For other predicates add `open Classical in` before the declaration.
* **`ℝ[X]` is `scoped`**: without `open Polynomial` you get a parse error at `[X]`.
* **`X` and `C` after `open Polynomial`**: fine. But after `open Real`/`open Nat` with `Polynomial` also open, ambiguity may appear for short names such as `sqrt` (`Real.sqrt`, `Nat.sqrt`, `NNReal.sqrt`) and `pi`/`π`. Prefer fully qualified names (`Real.sqrt`) in the statement, or use the prefix `√`.
* **Type ascription on numerals in sets:** `{(1, 1/2)}` is a `Set (ℝ × ℝ)` only when the expected type is known (the other side of the `=` fixes it).
* **Functions vs polynomials:** the functional-equation problems use plain Lean functions `f : ℝ → ℝ`, not `Polynomial`. Only use `ℝ[X]` when the problem talks about polynomials, roots, degrees or coefficients.
* **Coefficient cast:** a polynomial `x³ + a x² + b` with `a b : ℤ` is `X ^ 3 + C a * X ^ 2 + C b` in `ℤ[X]`. Over `ℝ[X]` with `a b : ℝ` the same code works. A cast between the two is `Polynomial.map (Int.castRingHom ℝ)`.
* **`let` inside theorem statements** is awkward. Introduce variables with defining equalities (`(hf : f = …)`).
* **Finset sums over `ℕ` ranges produce `ℕ` terms** unless you cast: `∑ k ∈ Finset.range n, (k : ℝ)` vs `((∑ k ∈ Finset.range n, k : ℕ) : ℝ)`. Both are valid but are different expressions.
* **`Finset.range n` is `0..n-1`**, `Finset.Icc 1 n` is `1..n`. An off-by-one here changes the problem.
* **Unused hypotheses are fine.** Include `0 < a` etc. even if "obvious".
* **Reserved words / identifiers to avoid** as variable names: `fun`, `at`, `from`, `have`, `show`, `end`, `open`, `let`, `λ`, and `π` when `open Real` is active. Unicode subscripts (`a₁`, `P₂`) and Greek letters (`α`, `β`) are fine as names (avoid `λ`).
* **Universe/`Type*` issues** do not arise in plain olympiad statements.
* **Answer problems:** the "find" part must be in the statement as an equation or a set equality. A theorem that merely says `∃ x, P x` is much weaker than "find all x".
* **Don't over-specify:** if the English says "positive integers", use `0 < n` (not `1 ≤ n` unless you prefer), and put the assumptions in hypotheses, not in the binder type.
* **`ℕ` includes 0.** "natural number n" in olympiad problems is usually positive: add `0 < n`.
* **Decimal literals** like `0.5` are legal for `ℝ` but prefer `1 / 2`.
* `Set.ncard` of an infinite set is `0`, `Finset.card` needs a `Finset`. For "infinitely many" use `Set.Infinite`.
* A statement involving `Polynomial.roots` of the zero polynomial gives `0` (empty multiset): add `P ≠ 0` if relevant.

### 4.4 Statement design reminders

* Name the theorem after the problem and keep every hypothesis from the English text.
* Each part (a), (b) is a separate theorem (or a conjunction in the conclusion).
* When the problem asks "Can …?", encode the true answer as `¬ …` or `…`.
* When the problem asks "Prove there are infinitely many …": `Set.Infinite {x | …}`.
* When the problem asks "Prove that … is a polynomial with integer coefficients": `∃ p : Polynomial ℤ, ∀ x : ℝ, f x = Polynomial.aeval x p`.
* "At least one non-real root": `∃ z : ℂ, z.im ≠ 0 ∧ Polynomial.aeval z P = 0`.
* Use `sorry` for proofs, never for hypotheses.

---

## 5. Key Files Structure

```
mathlib/
├── Mathlib.lean                                  (imports everything: `import Mathlib`)
└── Mathlib/
    ├── Data/
    │   ├── Real/
    │   │   ├── Basic.lean                        (ℝ, field/order structure)
    │   │   ├── Sqrt.lean                         (Real.sqrt, `√`)
    │   │   ├── Irrational.lean
    │   │   ├── Archimedean.lean                  (FloorRing ℝ instance)
    │   │   └── Pi/                               (Real.pi bounds)
    │   ├── Complex/
    │   │   ├── Basic.lean                        (ℂ, re, im, I)
    │   │   ├── Exponential.lean, Trigonometric.lean
    │   ├── Nat/
    │   │   ├── Factorial/Basic.lean              (Nat.factorial, scoped `n !`)
    │   │   ├── Choose/Basic.lean                 (Nat.choose)
    │   │   ├── Prime/Defs.lean, Prime/Basic.lean (Nat.Prime)
    │   │   ├── Fib/Basic.lean
    │   │   ├── Digits/Defs.lean
    │   │   ├── ModEq.lean                        (`≡ [MOD n]`)
    │   │   └── GCD/Basic.lean
    │   ├── Int/
    │   │   ├── GCD.lean                          (Int.gcd lemmas)
    │   │   └── ModEq.lean                        (`≡ [ZMOD n]`)
    │   ├── Finset/                               (Finset, Card)
    │   ├── Set/
    │   │   ├── Finite/Basic.lean                 (Set.Finite lemmas, Set.Infinite)
    │   │   └── Card.lean                         (Set.ncard, Set.encard)
    │   ├── PNat/Basic.lean
    │   └── Rat/Defs.lean
    ├── Algebra/
    │   ├── BigOperators/
    │   │   ├── Group/Finset/Defs.lean            (∑, ∏ notation)
    │   │   ├── Group/Finset/Basic.lean
    │   │   ├── Ring/Finset.lean
    │   │   └── Fin.lean
    │   ├── Order/
    │   │   ├── Floor.lean                        (re-exports Floor/*)
    │   │   ├── Floor/Defs.lean                   (⌊ ⌋, ⌈ ⌉, ⌊ ⌋₊, ⌈ ⌉₊, Int.fract)
    │   │   ├── Floor/Ring.lean, Floor/Semiring.lean
    │   │   ├── Chebyshev.lean, Rearrangement.lean
    │   │   └── Group/Unbundled/Abs.lean          (|x| macro)
    │   ├── Polynomial/
    │   │   ├── Basic.lean                        (Polynomial, X, C, `R[X]` scoped notation)
    │   │   ├── Eval/Defs.lean                    (eval, eval₂, map, comp, IsRoot)
    │   │   ├── AlgebraMap.lean                   (aeval)
    │   │   ├── Degree/Definitions.lean           (degree, natDegree)
    │   │   ├── Roots.lean                        (roots, aroots, rootSet, nthRoots)
    │   │   ├── Derivative.lean, Monic.lean, Splits.lean
    │   │   └── FieldDivision.lean, RingDivision.lean
    │   ├── MvPolynomial/Basic.lean
    │   ├── QuadraticDiscriminant.lean            (discrim)
    │   ├── GeomSum.lean, LinearRecurrence.lean
    │   ├── GCDMonoid/Basic.lean                  (gcd, lcm)
    │   └── Ring/Parity.lean                      (Even, Odd)
    ├── Analysis/
    │   ├── SpecialFunctions/
    │   │   ├── Pow/Real.lean                     (x ^ (y : ℝ))
    │   │   ├── Log/Base.lean                     (Real.log, Real.logb)
    │   │   └── Trigonometric/Basic.lean          (Real.sin, cos, π)
    │   ├── MeanInequalities.lean                 (AM-GM etc.)
    │   └── Complex/Polynomial/Basic.lean         (ℂ is algebraically closed)
    ├── Order/
    │   ├── Bounds/Defs.lean                      (IsLeast, IsGreatest)
    │   └── Interval/Finset/{Defs,Nat}.lean       (Finset.Icc, Ico, …)
    └── NumberTheory/Divisors.lean                (Nat.divisors)
```

---

## Appendix: Keyword checklist (from the sample problems), with where each is covered

| Keyword in problems | Where |
|---|---|
| natural number `n > 1`, positive integers/reals, non-zero reals | §2.7, §3.1, §3.2 |
| sums `1/(n²+1) + … + n/(n²+n)` | §3.1, §2.2 |
| cyclic fractions, constraints (`abc = 1`, `a/(1+b)+… = 1`) | §3.3 |
| `3^2008 + 4^2009` as a product of two large integers | §3.12 |
| quadratic / cubic polynomials, `P(α)` equal values | §3.7 |
| roots are squares / reciprocals of roots | §3.8, §3.9 |
| `2013!`, gcd of two values | §3.9, §2.5 |
| arithmetic progression, odd/even-indexed sums, "express d" | §3.14 |
| "find all x, y" with an inequality | §3.5 |
| can a, b, c be sides of a triangle | §3.16 |
| infinitely many reals with `a(a − 3{a})` an integer, fractional part | §3.11 |
| `x² + y² + z² − 2xyz = 1` | §3.4 |
| non-real roots, sum of non-real roots | §3.10 |
| `[α⁶] = 3`, greatest integer, real root of a quintic | §3.11 |
| functional equations `f : ℝ → ℝ` | §3.6 |
| unique ordered pair `(a, b)` of positive integers | §3.13 |
| recursively defined polynomial functions with integer coefficients | §3.15 |
| `a ≤ x < y < z ≤ c`, `a + b + c = x + y + z`, `abc = xyz` | §3.4 |
| least/greatest value, number of solutions | §3.18, §3.19 |
