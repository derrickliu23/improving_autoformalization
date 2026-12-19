# Lean 4 Mathlib Cheat Sheet: Stating Algebra Olympiad Problems

Scope: writing the **statement** of olympiad-style algebra problems (inequalities, sums and products,
polynomials and their roots, functional equations, sequences, floor and fractional part, gcd and divisibility,
"find all / find the value" problems) as Lean 4 theorems. Proofs are always `sorry`.
Everything below was checked against the Mathlib source tree provided (a recent, post-2025 version).

---

## 1. Installation & Import

### 1.1 The safe default

```lean
import Mathlib
```

This single line brings in all of Mathlib (every file listed in `Mathlib.lean`). It is the recommended choice: every name
and notation in this document is available after it. Fine-grained imports exist (below) but are only an optimisation;
if a fine-grained import is wrong the file fails with "unknown package/module", so when in doubt use `import Mathlib`.

### 1.2 Fine-grained imports (all paths verified to exist)

| Need | Import |
|---|---|
| `ℕ`, `ℤ`, `ℚ`, `ℝ`, `ℂ` notations | `Mathlib.Data.Nat.Notation`, `Mathlib.Data.Int.Notation`, `Mathlib.Data.Rat.Init`, `Mathlib.Data.Real.Basic`, `Mathlib.Data.Complex.Basic` |
| `∑ x ∈ s, f x`, `∏ x ∈ s, f x` | `Mathlib.Algebra.BigOperators.Group.Finset.Defs` |
| Sums over intervals, `Finset.sum_range_id` etc. | `Mathlib.Algebra.BigOperators.Intervals` |
| Big operators in rings / fields (`Finset.sum_mul`, `Finset.sum_div`) | `Mathlib.Algebra.BigOperators.Ring.Finset`, `Mathlib.Algebra.BigOperators.Field` |
| `Finset.Icc`, `Finset.Ico`, `Finset.Ioc`, `Finset.Ioo` | `Mathlib.Order.Interval.Finset.Defs`, `Mathlib.Order.Interval.Finset.Nat` |
| `Finset.range`, `Finset.card`, `Finset.filter` | `Mathlib.Data.Finset.Range`, `Mathlib.Data.Finset.Card`, `Mathlib.Data.Finset.Filter` |
| Order facts for sums (`Finset.sum_le_sum`) | `Mathlib.Algebra.Order.BigOperators.Group.Finset`, `Mathlib.Algebra.Order.BigOperators.Ring.Finset` |
| `Nat.factorial` and `n !` | `Mathlib.Data.Nat.Factorial.Basic` |
| `Nat.choose` | `Mathlib.Data.Nat.Choose.Basic` |
| `Nat.fib` | `Mathlib.Data.Nat.Fib.Basic` |
| `Nat.Prime` | `Mathlib.Data.Nat.Prime.Defs`, `Mathlib.Data.Nat.Prime.Basic` |
| `Nat.gcd`, `Nat.lcm`, `Nat.Coprime` | core Lean plus `Mathlib.Data.Nat.GCD.Basic` |
| `Int.gcd`, `Int.lcm`, `Int.gcdA` | `Mathlib.Data.Int.GCD` |
| `Nat.divisors`, `Nat.properDivisors` | `Mathlib.NumberTheory.Divisors` |
| `Nat.totient`, `φ` | `Mathlib.Data.Nat.Totient` |
| `Nat.digits` | `Mathlib.Data.Nat.Digits.Defs` |
| `Nat.factorization`, `Nat.primeFactors` | `Mathlib.Data.Nat.Factorization.Defs`, `Mathlib.Data.Nat.PrimeFin` |
| `padicValNat`, `padicValInt` | `Mathlib.NumberTheory.Padics.PadicVal.Defs` |
| `Nat.ModEq` (`a ≡ b [MOD n]`), `Int.ModEq` (`a ≡ b [ZMOD n]`) | `Mathlib.Data.Nat.ModEq`, `Mathlib.Data.Int.ModEq` |
| `ZMod n` | `Mathlib.Data.ZMod.Defs`, `Mathlib.Data.ZMod.Basic` |
| `Even`, `Odd`, `IsSquare` | `Mathlib.Algebra.Group.Even`, `Mathlib.Algebra.Ring.Parity` |
| `Squarefree` | `Mathlib.Algebra.Squarefree.Basic`, `Mathlib.Data.Nat.Squarefree` |
| `Nat.sqrt`, `Int.sqrt` | `Mathlib.Data.Nat.Sqrt`, `Mathlib.Data.Int.Sqrt` |
| `Real.sqrt`, `√x` | `Mathlib.Data.Real.Sqrt` |
| Real powers `x ^ (y : ℝ)` (`Real.rpow`) | `Mathlib.Analysis.SpecialFunctions.Pow.Real` |
| `Real.log`, `Real.logb` | `Mathlib.Analysis.SpecialFunctions.Log.Basic`, `Mathlib.Analysis.SpecialFunctions.Log.Base` |
| `Real.exp`, `Real.sin`, `Real.cos`, `Real.tan`, `Real.sinh`, `Real.cosh` | `Mathlib.Data.Complex.Exponential`, `Mathlib.Data.Complex.Trigonometric` |
| `Real.pi`, `π`, `Real.arctan` | `Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic`, `Mathlib.Analysis.SpecialFunctions.Trigonometric.Arctan` |
| `|x|` (`abs`) | `Mathlib.Algebra.Order.Group.Unbundled.Abs` (and `Mathlib.Algebra.Order.Group.Abs`) |
| `Int.floor`, `Int.ceil`, `Int.fract`, `Nat.floor`, `Nat.ceil` and `⌊x⌋`, `⌈x⌉`, `⌊x⌋₊`, `⌈x⌉₊` | `Mathlib.Algebra.Order.Floor.Defs` (also `Floor.Ring`, `Floor.Semiring`; umbrella `Mathlib.Algebra.Order.Floor`) |
| `Rat.floor` facts | `Mathlib.Data.Rat.Floor` |
| Irrational numbers `Irrational x` | `Mathlib.Data.Real.Irrational` |
| Complex numbers, `Complex.re/im/I`, `‖z‖` | `Mathlib.Data.Complex.Basic`, `Mathlib.Data.Complex.Norm`, `Mathlib.Analysis.Complex.Basic` |
| Non-negative reals `ℝ≥0` | `Mathlib.Data.NNReal.Defs` |
| `Polynomial R`, `R[X]`, `X`, `C`, `monomial`, `coeff` | `Mathlib.Algebra.Polynomial.Basic` |
| `Polynomial.eval`, `eval₂`, `map`, `comp`, `IsRoot` | `Mathlib.Algebra.Polynomial.Eval.Defs` |
| `Polynomial.degree`, `natDegree`, `leadingCoeff`, `Monic`, `nextCoeff` | `Mathlib.Algebra.Polynomial.Degree.Definitions`, `Mathlib.Algebra.Polynomial.Monic` |
| `Polynomial.roots`, `rootSet`, `aroots`, `nthRoots` | `Mathlib.Algebra.Polynomial.Roots` |
| `Polynomial.aeval` (evaluation in an algebra, e.g. `ℤ[X]` at a real number) | `Mathlib.Algebra.Polynomial.AlgebraMap` |
| `Polynomial.derivative` | `Mathlib.Algebra.Polynomial.Derivative` |
| `Polynomial.Splits` | `Mathlib.Algebra.Polynomial.Splits` |
| `MvPolynomial` | `Mathlib.Algebra.MvPolynomial.Basic` |
| `discrim a b c` (quadratic discriminant) | `Mathlib.Algebra.QuadraticDiscriminant` |
| Geometric sums `x^0 + ... + x^(n-1)` | `Mathlib.Algebra.GeomSum` |
| Sets: `Set.Finite`, `Set.Infinite`, `Set.ncard`, `Set.encard` | `Mathlib.Data.Finite.Defs`, `Mathlib.Data.Set.Finite.Basic`, `Mathlib.Data.Set.Card` |
| `IsLeast`, `IsGreatest`, `upperBounds`, `lowerBounds` | `Mathlib.Order.Bounds.Defs` |
| `Monotone`, `StrictMono`, `Antitone`, `StrictAnti` | `Mathlib.Order.Monotone.Defs` |
| `Function.Periodic` | `Mathlib.Algebra.Ring.Periodic` |
| `ConvexOn`, `ConcaveOn` | `Mathlib.Analysis.Convex.Function` |
| `f^[n]` (iterates) | `Mathlib.Logic.Function.Iterate` |
| Arithmetic functions `σ`, `μ`, `Ω`, `ω`, `ζ` | `Mathlib.NumberTheory.ArithmeticFunction` |
| Pythagorean triples, Pell, Zsqrtd (`ℤ√d`) | `Mathlib.NumberTheory.PythagoreanTriples`, `Mathlib.NumberTheory.Pell`, `Mathlib.NumberTheory.Zsqrtd.Basic` |
| Linear recurrences | `Mathlib.Algebra.LinearRecurrence` |
| AM-GM, Hölder, Jensen-type inequalities (statements) | `Mathlib.Analysis.MeanInequalities`, `Mathlib.Analysis.MeanInequalitiesPow` |
| Chebyshev and rearrangement inequalities | `Mathlib.Algebra.Order.Chebyshev`, `Mathlib.Algebra.Order.Rearrangement` |

Tip: after any fine-grained import list you still need `import Mathlib.Tactic` only if you use tactics; statements with `sorry` do not.

### 1.3 Namespaces and scopes: what must be opened

Notation that is **global** (works with only the import): `ℕ ℤ ℚ ℝ ℂ ℕ+`, `∑ x ∈ s, f x`, `∏ x ∈ s, f x`,
`|x|`, `√x`, `⌊x⌋`, `⌈x⌉`, `⌊x⌋₊`, `⌈x⌉₊`, `a ≡ b [MOD n]`, `a ≡ b [ZMOD n]`, `f^[n]`, `∣` (divides), `∃!`, `⁻¹`, `∘`, `''` (image), `⁻¹'` (preimage).

Notation that is **scoped** (needs an `open`):

| Notation | Meaning | Open |
|---|---|---|
| `n !` (written `n !` or `(n + 1)!`) | `Nat.factorial n` | `open scoped Nat` (or `open Nat`) |
| `φ n` | `Nat.totient n` | `open scoped Nat` |
| `π` | `Real.pi` | `open Real` (or `open scoped Real`) |
| `R[X]` | `Polynomial R` | `open Polynomial` (or `open scoped Polynomial`) |
| `#s` | `Finset.card s` | `open Finset` (or `open scoped Finset`) |
| `ℝ≥0` | `NNReal` | `open scoped NNReal` |
| `σ`, `μ`, `Ω`, `ω`, `ζ` | arithmetic functions | `open scoped ArithmeticFunction` (sub-scopes like `ArithmeticFunction.sigma` exist too) |
| `[[a, b]]` | `Finset.uIcc a b` | `open scoped FinsetInterval` |
| `ℤ√d` | `Zsqrtd d` | global prefix notation in `Mathlib.NumberTheory.Zsqrtd.Basic` |

Recommended header (works for almost every algebra statement):

```lean
import Mathlib

open Finset Real Polynomial
open scoped Nat
```

Cautions about `open`:
- Do **not** `open Nat Real` together and then write `sqrt`: `Nat.sqrt`, `Real.sqrt` and `NNReal.sqrt` become ambiguous. Use `√x` or the fully qualified `Real.sqrt x`.
- With `open Finset Polynomial`, bare `map`, `eval`, `range` can be ambiguous with other namespaces. Prefer dot notation (`p.map f`, `p.eval x`) or qualified names (`Finset.range n`).
- `open Real` makes `exp`, `log`, `sin`, `cos`, `sqrt`, `logb`, `pi` available unqualified, but `Nat.log` / `Real.log` clash if `Nat` is also opened. Use `open scoped Nat`, not `open Nat`.
- `open BigOperators` is **not needed** anymore (the notation is global). It is still harmless: `open scoped BigOperators` is accepted.
- Writing `open Polynomial in theorem foo ...` scopes the open to a single declaration.

---

## 2. Available Namespaces and Symbols

### 2.1 Number types and coercions

| Type | Notation / name | Notes |
|---|---|---|
| Natural numbers | `ℕ` (`Nat`) | truncated subtraction `3 - 5 = 0`, floor division `7 / 2 = 3`, `%` remainder |
| Integers | `ℤ` (`Int`) | `/` is floor division (`Int.ediv`), `%` is `Int.emod` (non-negative remainder for positive divisor) |
| Rationals | `ℚ` (`Rat`) | `q.num : ℤ`, `q.den : ℕ` |
| Reals | `ℝ` (`Real`) | field operations, `x / 0 = 0`, `0⁻¹ = 0` |
| Complex | `ℂ` (`Complex`) | `z.re`, `z.im`, `Complex.I`, `Complex.ofReal`, `‖z‖`, `Complex.normSq z` |
| Positive naturals | `ℕ+` (`PNat`) | rarely needed; prefer `ℕ` with `0 < n` |
| Non-negative reals | `ℝ≥0` (`NNReal`) | needs `open scoped NNReal` |
| Residues | `ZMod n` | `(a : ZMod n)` for a cast |
| Finite index types | `Fin n` | `a : Fin n → ℝ` models `a₁, ..., aₙ` |

Casts: `(n : ℝ)` for `n : ℕ` is `Nat.cast`, printed `↑n`. `((n : ℤ) : ℝ)` casts via `ℤ`. `(x : ℂ)` for `x : ℝ` is `Complex.ofReal`.
Elaboration rule of thumb: in `(1 : ℝ) / (k * (k + 1))` with `k : ℕ`, Lean inserts `↑k` at the leaves, so the whole expression is real.

### 2.2 Comparison, arithmetic and logic

- Order and equality: `<`, `≤`, `>`, `≥`, `=`, `≠`; `max a b`, `min a b`; `|x|` (no space after the opening bar is the safe form: `|x - 1|`).
- Powers: `x ^ n` with `n : ℕ` (monoid power); `x ^ (y : ℝ)` real power (`Real.rpow`); `x ^ (-1 : ℤ)` integer power in a field (`zpow`); `x⁻¹` inverse; `Real.sqrt x`, `√x`; cube root: `x ^ ((1 : ℝ) / 3)` (valid only meaningfully for `x ≥ 0`).
- Divisibility: `a ∣ b` (type `\mid`, **not** the ASCII bar `|`). `Even n`, `Odd n`, `IsSquare n`, `Squarefree n`, `Nat.Prime p`, `Nat.Coprime a b`.
- Congruence: `a ≡ b [MOD n]` for `ℕ`, `a ≡ b [ZMOD n]` for `ℤ`; or `a % n = b % n`; or `(a : ZMod n) = b`.
- Logic: `∀ x : ℝ, P x`, `∀ x > 0, P x` (binder predicate), `∃ x : ℝ, P x`, `∃! x : ℝ, P x` (exists unique), `P ∧ Q`, `P ∨ Q`, `¬ P`, `P → Q`, `P ↔ Q`, `True`, `False`.
- Set-builder: `{x : ℝ | P x}`, `{x | P x}`, `Set.univ`, `Set.range f`, `f '' S`, `f ⁻¹' S`, `S ∩ T`, `S ∪ T`, `x ∈ S`, `S ⊆ T`, `Set.Icc a b`, `Set.Ioo a b`, `Set.Ici a`, `Set.Ioi a`, `Set.Iic a`, `Set.Iio a`.
- Minimum/maximum of a set of values: `IsLeast S m`, `IsGreatest S M`, `sInf S`, `sSup S`, `⨆ i, f i`, `⨅ i, f i`, `upperBounds S`, `lowerBounds S`, `BddAbove S`, `BddBelow S`.

### 2.3 Finite sums and products (`Finset`)

Syntax (the form `∑ i ∈ s, f i`; the old `∑ i in s, f i` is deprecated, do not write it):

| Written | Meaning |
|---|---|
| `∑ i ∈ Finset.range n, f i` | `f 0 + f 1 + ... + f (n-1)` (**n terms, starts at 0**) |
| `∑ i ∈ Finset.Icc 1 n, f i` | `f 1 + ... + f n` |
| `∑ i ∈ Finset.Ico a b, f i` | indices `a ≤ i < b` |
| `∑ i ∈ Finset.Ioc a b, f i` | indices `a < i ≤ b` |
| `∑ i ∈ Finset.Ioo a b, f i` | indices `a < i < b` |
| `∑ i : Fin n, f i` | sum over all of `Fin n` (uses `Finset.univ`) |
| `∑ i, f i` | sum over `Finset.univ` for a `Fintype` index |
| `∑ i ∈ s with p i, f i` | sum over `s.filter p` |
| `∑ i ∈ Finset.range n with Even i, f i` | sum over even indices in `range n` |
| `∑ (i ∈ s) (j ∈ t), f i j` | double sum over `s ×ˢ t` |
| `∑ i ∈ s, ∑ j ∈ t, f i j` | iterated sum |
| `∏ i ∈ Finset.Icc 1 n, f i` | product, same binder forms |
| `∑ i ∈ ({1, 2, 3} : Finset ℕ), f i` | explicit finite set |
| `∑ x ∈ P.roots.toFinset, g x` | sum over distinct roots (a `Finset`) |

Sums over a binder with a predicate: `∑ i < n, f i` means `Finset.Iio n`, `∑ i ≤ n, f i` means `Finset.Iic n` (works in `ℕ`, includes 0).
`Finset.sum s f` and `Finset.prod s f` are the underlying functions.

Index shifts for odd/even terms: for `a₁, a₃, ..., a_{2n-1}` use `∑ i ∈ Finset.Icc 1 n, a (2 * i - 1)` (natural subtraction is safe as `i ≥ 1`) or `∑ i ∈ Finset.range n, a (2 * i + 1)` with zero-based sequence. State clearly which index convention (0-based or 1-based) you use.

Finset basics: `Finset.range n = {0, ..., n-1}`, `Finset.Icc a b`, `Finset.univ`, `Finset.card s` (or `#s` with `open Finset`), `Finset.filter p s` (also `{x ∈ s | p x}`), `Finset.image f s`, `s.sup'`, `s.max'`, `s.min'`, `Finset.sum_const`, `Finset.prod_const`, `Finset.sum_range_succ`, `Finset.prod_range_succ`.
Statements already in Mathlib that are useful as templates: `Finset.sum_range_id_mul_two : (∑ i ∈ range n, i) * 2 = n * (n - 1)`, `Finset.sum_range_id : ∑ i ∈ range n, i = n * (n - 1) / 2`, `mul_geom_sum : (x - 1) * ∑ i ∈ range n, x ^ i = x ^ n - 1`, `geom_sum_eq (h : x ≠ 1) (n : ℕ) : ∑ i ∈ range n, x ^ i = (x ^ n - 1) / (x - 1)`.

### 2.4 Sequences, progressions, recursions

Mathlib has no dedicated "arithmetic progression" structure for statements; encode as hypotheses.

- Sequence: `a : ℕ → ℝ` (index 0-based) or `a : ℕ → ℝ` used only for indices `≥ 1`.
- Arithmetic progression with common difference `d`: `∀ n, a (n + 1) = a n + d` (or `∀ n, a n = a 0 + n * d`). For a **finite** progression of length `m` use `∀ i, i + 1 < m → a (i + 1) = a i + d`, or index by `Fin m`.
- Geometric progression: `∀ n, a (n + 1) = r * a n`.
- Recurrence: `a 0 = c₀`, `a 1 = c₁`, `∀ n, a (n + 2) = ...`. For recurrences valid only for `n ≥ 1`: `∀ n ≥ 1, ...` (binder predicate) or `∀ n, 1 ≤ n → ...`.
- Sequence of functions: `f : ℕ → ℝ → ℝ`, with `f 0 = fun x => 1` and `∀ n ≥ 1, ∀ x, ...`.
- Iterates: `f^[n] x` (`Nat.iterate f n x`).
- Natural-number sequences with natural subtraction are dangerous: `a (n - 1)` at `n = 0` is `a 0`. Write the hypothesis so that `n ≥ 1` is explicit.
- Special sequences: `Nat.fib n`, `Nat.factorial n`, `n.choose k`, `Polynomial.Chebyshev.T R n` (in `Mathlib.RingTheory.Polynomial.Chebyshev`), `LinearRecurrence` (`Mathlib.Algebra.LinearRecurrence`).
- Series/limits are outside this scope; see `Mathlib.Analysis.SpecificLimits.Basic` and `Mathlib.Topology.Algebra.InfiniteSum.Basic` if a problem needs `∑'` or `Filter.Tendsto`.

### 2.5 Functions and functional equations

- Function type: `f : ℝ → ℝ`, `f : ℕ → ℕ`, `f : ℤ → ℤ`, `f : ℚ → ℚ`, `f : ℝ → ℝ → ℝ`.
- Hypothesis for all values: `∀ x y z : ℝ, f (x ^ 2 + y * f z) = ...`.
- Use `fun x => ...` (or `fun x ↦ ...`) for explicit functions: `f = fun x => 2 * x + 1`, or `∀ x, f x = 2 * x + 1`.
- Properties: `Function.Injective f`, `Function.Surjective f`, `Function.Bijective f`, `Function.Periodic f c`, `Monotone f`, `StrictMono f`, `Antitone f`, `StrictAnti f`, `MonotoneOn f S`, `StrictMonoOn f S`, `Continuous f`, `ContinuousOn f S`, `Differentiable ℝ f`, `deriv f x`, `ConvexOn ℝ S f`, `ConcaveOn ℝ S f`, `Function.Even f` / `Function.Odd f` (`Mathlib.Algebra.Group.EvenFunction`; these are `protected`, always qualify them) or simply `∀ x, f (-x) = f x` / `∀ x, f (-x) = -f x`.
- Composition `f ∘ g`, `(f ∘ g) x`, `f (g x)`, iterate `f^[n] x`.
- "Find all functions": see Section 3.6 for the three standard encodings (set equality, `∀ f, P f ↔ f = ...`, `answer` placeholder).
- Domain restrictions: positive reals domain `f : ℝ → ℝ` with `∀ x > 0, ...` and behaviour outside irrelevant; or `f : {x : ℝ // 0 < x} → ℝ` (a subtype, harder to read) or `f : ℝ≥0 → ℝ≥0`. Prefer the first.

### 2.6 Polynomials (`Polynomial`, `open Polynomial`)

Objects:
- `Polynomial ℝ`, also written `ℝ[X]` (with `open Polynomial`). Over integers `ℤ[X]`, rationals `ℚ[X]`, complex `ℂ[X]`, `(ZMod p)[X]`.
- `Polynomial.X : R[X]` the variable. `Polynomial.C a : R[X]` the constant polynomial (a ring homomorphism `R →+* R[X]`). Numerals are polynomials directly: `X ^ 3 - 2 * X + 1 : ℝ[X]`.
- Coefficients that are real variables **must** be wrapped in `C`: `X ^ 2 + C a * X + C b : ℝ[X]` (writing `a * X` fails because `a : ℝ` is not a polynomial). `Polynomial.monomial n a = C a * X ^ n`.
- `Polynomial.map f p` applies a ring hom to coefficients (e.g. `p.map (Int.castRingHom ℝ)`, `p.map (algebraMap ℤ ℝ)`).

Evaluation:
- `Polynomial.eval x p` (also `p.eval x`) is `p(x)`. Note the argument order: **point first**, then polynomial.
- `p.IsRoot a` means `p.eval a = 0`.
- `Polynomial.aeval x p` evaluates `p : R[X]` at `x : A` for an `R`-algebra `A`; for `p : ℤ[X]` and `x : ℝ` this gives a real. Prefer `eval` for `ℝ[X]` at reals, `aeval` when coefficients live in a smaller ring (`ℤ[X]`, `ℚ[X]`) or to evaluate at complex numbers.
- `Polynomial.eval₂ f x p` evaluates after applying the ring hom `f`.
- `p.comp q` is `p(q(x))`; `p * q`, `p + q`, `p ^ n` ring operations; `Polynomial.derivative p` (or `derivative p`; `open Polynomial` gives `derivative`), `p.divByMonic q` (`/ₘ`), `p /ₘ q`, `p %ₘ q`, `p ∣ q`.

Shape:
- `p.degree : WithBot ℕ` (`p.degree = 3` works), `p.natDegree : ℕ`, `p.leadingCoeff`, `p.coeff n : R` (coefficient of `X ^ n`), `p.Monic`, `p.nextCoeff`, `p.coeffs` (finite set of nonzero coefficients), `p.support`.

Roots:
- `p.roots : Multiset R` (with multiplicities; requires `IsDomain R`); `p.roots.toFinset : Finset R` (distinct roots); `Multiset.card p.roots`, `p.roots.sum`, `p.roots.prod`, `p.roots.map f`.
- `p.rootSet S : Set S` (distinct roots in an algebra `S`; e.g. `p.rootSet ℂ` for `p : ℝ[X]`).
- `p.aroots S : Multiset S` (roots of the mapped polynomial in `S`, with multiplicity; e.g. `(p.aroots ℂ)`).
- `Polynomial.nthRoots n a`, `Polynomial.nthRootsFinset n a`.
- `Polynomial.Splits i f` : `f` splits over the field `L` via the ring hom `i : K →+* L` (this Mathlib version takes `i` as the first explicit argument; the predicate is a function of `i` and `f`, so `Polynomial.Splits (RingHom.id ℝ) p` for "all roots real").
- Vieta relations are statement-level objects: `Polynomial.coeff`, `Polynomial.roots`, `Multiset.esymm` (symmetric sums) can express them; most olympiad statements simply state them via `roots.sum` or via hypotheses on eval.

Multivariate: `MvPolynomial (Fin 2) ℝ`, `MvPolynomial.X i`, `MvPolynomial.C a`, `MvPolynomial.eval f p` (rare).

Quadratics: `discrim a b c = b ^ 2 - 4 * a * c` (`Mathlib.Algebra.QuadraticDiscriminant`); lemma `quadratic_eq_zero_iff` characterizes roots. For plain statements just write `a * x ^ 2 + b * x + c = 0`.

### 2.7 Integer-valued functions: floor, ceiling, fractional part

- `⌊x⌋ : ℤ` is `Int.floor x` (the greatest integer `≤ x`) - the problem's "[x]" or "⌊x⌋". `⌈x⌉ : ℤ` is `Int.ceil x`.
- `Int.fract x : ℝ` is `x - ⌊x⌋` (the fractional part "{x}"; there is no `{x}` notation, because `{}` is set notation). Always in `[0, 1)`; for negative `x` it is `x - ⌊x⌋` (so `{-3.4} = 0.6`).
- `⌊x⌋₊ : ℕ` is `Nat.floor x` (`0` for `x < 0`), `⌈x⌉₊ : ℕ` is `Nat.ceil x`.
- Need to compare with reals: `(⌊x⌋ : ℝ) ≤ x`, `x < ⌊x⌋ + 1` (Lean inserts the cast when `x : ℝ`).
- "is an integer": `∃ k : ℤ, x = k` (for `x : ℝ`) or `x ∈ Set.range ((↑) : ℤ → ℝ)`, or `Int.fract x = 0`, or `∃ k : ℤ, (k : ℝ) = x`.
- "positive real, not an integer": `0 < a ∧ ¬ ∃ k : ℤ, a = k`.
- Typeclass note: for these functions the ordered ring needs `[Ring α] [LinearOrder α] [IsStrictOrderedRing α] [FloorRing α]`; ℝ and ℚ have this instance.

### 2.8 Number theory vocabulary

| Concept | Lean |
|---|---|
| prime | `Nat.Prime p`, `p.Prime` (for `p : ℕ`) |
| gcd of naturals | `Nat.gcd a b` (also `a.gcd b`) |
| gcd of integers | `Int.gcd a b : ℕ` (non-negative natural), `GCDMonoid.gcd a b` / `gcd a b` for general rings |
| lcm | `Nat.lcm a b`, `Int.lcm a b` |
| coprime | `Nat.Coprime a b`, `IsCoprime a b` (general rings), `Int.gcd a b = 1` |
| factorial | `Nat.factorial n`, `n !` with `open scoped Nat` |
| binomial | `Nat.choose n k`, `n.choose k`; `Nat.descFactorial`, `Nat.ascFactorial` |
| Fibonacci | `Nat.fib n` |
| divisors | `Nat.divisors n : Finset ℕ`, `Nat.properDivisors n`, `n ∣ m` |
| number of divisors | `(Nat.divisors n).card` or `ArithmeticFunction.sigma 0 n` |
| sum of divisors | `∑ d ∈ Nat.divisors n, d` |
| Euler totient | `Nat.totient n` / `φ n` |
| digits | `Nat.digits 10 n : List ℕ` (little-endian), `(Nat.digits 10 n).sum` |
| prime factorization | `Nat.primeFactors n`, `Nat.factorization n p`, `padicValNat p n` |
| multiplicity of exponent | `emultiplicity`, `multiplicity` (`Mathlib.RingTheory.Multiplicity`) |
| parity | `Even n`, `Odd n`, `n % 2 = 0`, `n % 2 = 1` |
| squares | `IsSquare n`, `∃ k, n = k ^ 2`, `Nat.sqrt n` |
| `n`-th root | `x ^ ((1 : ℝ) / n)`, `Polynomial.nthRoots` |
| absolute value | `|a|` for `ℝ`, `ℤ`; `Int.natAbs a : ℕ`; `‖z‖` for complex |
| rounding | `Int.toNat`, `Nat.floor`, `Nat.ceil`, `Int.floor` |
| irrationality | `Irrational x` |
| Pythagorean triples | `PythagoreanTriple x y z` (`x*x + y*y = z*z` over ℤ) |
| Pell's equation | `Pell.Solution₁ d` |

### 2.9 Elementary real functions

- `Real.sqrt x` / `√x` (returns `0` for negative `x`); `Real.exp x`; `Real.log x` (natural logarithm; `Real.log 0 = 0`, `Real.log (-x) = Real.log x`); `Real.logb b x` (log base `b`); `Real.sin`, `Real.cos`, `Real.tan`, `Real.arctan`, `Real.sinh`, `Real.cosh`; `Real.pi`/`π`; `Real.exp 1` for Euler's number (no `e` constant).
- Real powers `x ^ (y : ℝ)`; for natural exponents write `x ^ (n : ℕ)` (default for numerals `x ^ 2`, `x ^ 3`).
- `Real.toNNReal`, `NNReal.sqrt`.
- Complex: `Complex.exp`, `Complex.I`, `Complex.abs` is **deprecated**; use the norm `‖z‖` or `Complex.normSq z`; `z.re`, `z.im`, `starRingEnd ℂ z` (conjugate, `conj z` with `open ComplexConjugate`).

### 2.10 Counting and cardinality

- `Finset.card s` / `#s` (with `open Finset`), `Set.ncard S : ℕ` (junk value `0` for infinite sets), `Set.encard S : ℕ∞`, `Nat.card α`, `Fintype.card α`.
- `S.Finite`, `S.Infinite` (`Set.Finite S`, `Set.Infinite S`; note `Set.Infinite S` is `¬ S.Finite`). "There are infinitely many positive reals with property P" is `{a : ℝ | 0 < a ∧ P a}.Infinite`.
- `Infinite α` is the type-class version for a type.
- Surjection/injection: `Function.Injective`, `Function.Surjective`.

### 2.11 Typeclasses you will meet when stating general lemmas

Current Mathlib uses mixin classes. Old names such as `LinearOrderedField` and `LinearOrderedRing` **no longer exist** in this version. A generic ordered field is written

```lean
variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
```

(`IsOrderedRing` is the weaker version; `IsStrictOrderedRing` is what you need for `0 < a → 0 < b → 0 < a * b`.) For olympiad statements you almost never need generic types; just use `ℝ`, `ℤ`, `ℕ`, `ℚ`, `ℂ`.
For a field with char 0 and a finite division: `[Field K] [CharZero K]`.

---

## 3. Minimal Usage Examples

All examples below are complete files that should compile out of the box (modulo `sorry`, which only produces a warning).
They are illustrative statements of my own; they are not derived from any problem set. Each begins with the same header unless noted.

### 3.0 The standard header

```lean
import Mathlib

open Finset Real Polynomial
open scoped Nat
```

### 3.1 Finite sums and products, and the types involved

```lean
import Mathlib

open Finset

-- n terms, indices 0 .. n-1. The summand is cast to ℝ because the equation is in ℝ.
theorem sum_first_odd (n : ℕ) :
    ∑ i ∈ Finset.range n, (2 * (i : ℝ) + 1) = (n : ℝ) ^ 2 := by
  sorry

-- Indices 1 .. n (Finset.Icc includes both endpoints). Division is real because of the (1 : ℝ).
theorem telescoping_sum (n : ℕ) (hn : 0 < n) :
    ∑ k ∈ Finset.Icc 1 n, (1 : ℝ) / (k * (k + 1)) = (n : ℝ) / (n + 1) := by
  sorry

-- A product over Icc, and a sum with a filter on the index (even indices only).
theorem product_and_filtered_sum (n : ℕ) :
    ∏ k ∈ Finset.Icc 1 n, ((k : ℝ) + 1) / k = (n : ℝ) + 1 := by
  sorry

theorem even_index_sum (n : ℕ) :
    ∑ i ∈ Finset.range (2 * n) with Even i, (i : ℝ) = (n : ℝ) * (n - 1) := by
  sorry

-- A sum over Fin n: the "∑ i" form uses Finset.univ.  Real exponent via rpow needs the (1 : ℝ) cast.
theorem amgm_fin (n : ℕ) (hn : 0 < n) (a : Fin n → ℝ) (ha : ∀ i, 0 < a i) :
    (∏ i, a i) ^ ((1 : ℝ) / n) ≤ (∑ i, a i) / n := by
  sorry
```

Why: `Finset.Icc 1 n : Finset ℕ`; the sum variable `k` is a natural number; `(k : ℝ)` is a cast. `n / (n + 1)` on the right side is real because the left side is real.
Using `(2 : ℕ) ^ n` vs `2 ^ n` in a real equation: Lean elaborates `2 ^ n` as `(2 : ℝ) ^ n` there; if you want natural-number power cast afterwards write `((2 ^ n : ℕ) : ℝ)`.

### 3.2 Inequalities for positive reals

```lean
import Mathlib

theorem inequality_two_variables (p q : ℝ) (hp : 0 < p) (hq : 0 < q) :
    p / q + q / p ≥ 2 := by
  sorry

-- Constraint written as a hypothesis; chain of strict inequalities; a numeric rational constant.
theorem inequality_with_constraint (a b c : ℝ) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c)
    (h : a * b * c = 1) :
    a + b + c ≥ 3 := by
  sorry

-- Double inequality: use ∧.  Also shows sqrt and |.|.
theorem double_inequality (x : ℝ) (hx : 1 ≤ x) :
    x ≤ x ^ 2 ∧ Real.sqrt x ≤ x ∧ |x - 1| = x - 1 := by
  sorry

-- A condition on three variables with strict ordering a < b < c.
theorem ordered_triple (a b c : ℝ) (hab : a < b) (hbc : b < c) :
    (a + b + c) / 3 < c ∧ a < (a + b + c) / 3 := by
  sorry
```

Why: positivity is written as `0 < a` (hypothesis) rather than via a subtype; `a, b, c : ℝ` are declared once. Writing `(ha : a > 0)` is also fine.

### 3.3 Polynomials

```lean
import Mathlib

open Polynomial

-- The constant polynomial C m uses a real variable m; numerals need no C.
theorem quadratic_has_two_real_roots (m : ℝ) (hm : 2 < |m|) :
    ∃ x y : ℝ, x ≠ y ∧ (X ^ 2 - C m * X + 1 : ℝ[X]).IsRoot x ∧ (X ^ 2 - C m * X + 1 : ℝ[X]).IsRoot y := by
  sorry

-- The same fact with eval; note eval takes the point first.
theorem quadratic_eval (m : ℝ) (hm : 2 < |m|) :
    ∃ x y : ℝ, x ≠ y ∧ eval x (X ^ 2 - C m * X + 1 : ℝ[X]) = 0 ∧ (X ^ 2 - C m * X + 1 : ℝ[X]).eval y = 0 := by
  sorry

-- Roots as a Multiset (with multiplicity); the literal {1, 2, 3} is a Multiset ℝ.
theorem roots_of_cubic : (X ^ 3 - 6 * X ^ 2 + 11 * X - 6 : ℝ[X]).roots = {1, 2, 3} := by
  sorry

-- A polynomial given by a hypothesis with symbolic coefficients, and degree / coefficient claims.
theorem monic_quartic_coefficient (a b : ℝ) (P : ℝ[X])
    (hP : P = X ^ 4 + C a * X ^ 3 + C b) :
    P.Monic ∧ P.natDegree = 4 ∧ P.coeff 3 = a ∧ P.coeff 1 = 0 := by
  sorry

-- Non-real complex roots of a real polynomial: view it over ℂ with rootSet (a Set ℂ),
-- then take the elements with nonzero imaginary part.
theorem count_nonreal_roots :
    {z : ℂ | z ∈ (X ^ 3 - 8 : ℝ[X]).rootSet ℂ ∧ z.im ≠ 0}.ncard = 2 := by
  sorry

-- The same with explicit powers in ℂ, and the sum of all complex roots counted with multiplicity.
theorem sum_of_complex_roots :
    ((X ^ 3 - 8 : ℝ[X]).aroots ℂ).sum = 0 := by
  sorry

-- A polynomial with integer coefficients (ℤ[X]) evaluated at a real number with aeval.
theorem algebraic_integer_example :
    ∃ p : ℤ[X], p.Monic ∧ p.natDegree = 4 ∧ aeval (√2 + √3) p = 0 := by
  sorry

-- Relation between the roots of two polynomials over ℝ, as multisets over ℂ:
-- "the roots of q are the cubes of the roots of p".
theorem roots_relation (p q : ℝ[X]) (hp : p ≠ 0) (hq : q ≠ 0)
    (h : q.aroots ℂ = (p.aroots ℂ).map (fun r => r ^ 3)) :
    q.natDegree = p.natDegree := by
  sorry

-- The same relation phrased with evaluation instead of roots: a root x of p gives a root x^3 of q.
theorem roots_relation_eval (p q : ℝ[X]) (h : ∀ x : ℝ, p.eval x = 0 → q.eval (x ^ 3) = 0) (x : ℝ)
    (hx : p.IsRoot x) : q.IsRoot (x ^ 3) := by
  sorry

-- The value shared by several polynomials at a single point.
theorem common_value (a b : ℝ) (α : ℝ)
    (h : eval α (X ^ 2 - C a : ℝ[X]) = eval α (X ^ 3 - C b : ℝ[X])) :
    α ^ 2 - a = α ^ 3 - b := by
  sorry
```

Why: `(... : ℝ[X])` ascription forces polynomial arithmetic. Without it `X ^ 2 - C m * X + 1` is also inferred once `X`'s type is known; the ascription is the safest form.
`IsRoot` is a `Prop` equivalent to `eval x p = 0`; `roots` is a `Multiset`; `rootSet S` is a `Set S`.

### 3.4 Floor, fractional part, integrality

```lean
import Mathlib

-- Floor returns ℤ; to compare with reals Lean casts automatically.
theorem floor_double (x : ℝ) : ⌊2 * x⌋ = ⌊x⌋ + ⌊x + 1 / 2⌋ := by
  sorry

-- The fractional part is Int.fract; no curly-brace notation.
theorem fract_bounds (x : ℝ) : 0 ≤ Int.fract x ∧ Int.fract x < 1 ∧ Int.fract x = x - ⌊x⌋ := by
  sorry

-- Nat.floor returns ℕ and is written ⌊x⌋₊; Nat.ceil is ⌈x⌉₊.
theorem natfloor_example (x : ℝ) (hx : 0 ≤ x) : (⌊x⌋₊ : ℝ) ≤ x ∧ x < ⌊x⌋₊ + 1 := by
  sorry

-- "x is an integer": existence of an integer equal to x.
theorem integer_condition (x : ℝ) (h : x ^ 2 - 4 * x + 4 = 0) : ∃ k : ℤ, x = k := by
  sorry

-- "x is not an integer, but x * (x - Int.fract x) is":  mix of floor, fract, and integrality.
theorem integer_with_fract (x : ℝ) (hx : 0 < x) (hnot : ¬ ∃ k : ℤ, x = k)
    (h : ∃ m : ℤ, x * (x + Int.fract x) = m) : x ≠ 0 := by
  sorry
```

### 3.5 Sequences and progressions

```lean
import Mathlib

-- Arithmetic progression a 0, a 1, ... with common difference d (0-based indexing).
theorem ap_first_ten (a : ℕ → ℝ) (d : ℝ) (h : ∀ n, a (n + 1) = a n + d) :
    ∑ i ∈ Finset.range 10, a i = 10 * a 0 + 45 * d := by
  sorry

-- A finite progression of 2m terms, 1-based: terms a 1, ..., a (2m).
theorem finite_ap (m : ℕ) (a : ℕ → ℝ) (d : ℝ)
    (h : ∀ i, 1 ≤ i → i < 2 * m → a (i + 1) = a i + d) :
    ∑ i ∈ Finset.Icc 1 m, (a (2 * i) - a (2 * i - 1)) = m * d := by
  sorry

-- A recurrence with initial value; the closed form is a ℝ-valued claim about every index.
theorem linear_recurrence (a : ℕ → ℝ) (h0 : a 0 = 1) (h : ∀ n, a (n + 1) = 2 * a n + 3) :
    ∀ n, a n = 2 ^ (n + 2) - 3 := by
  sorry

-- A recurrence valid only for n ≥ 1 and defining a sequence of real functions.
theorem function_sequence (f : ℕ → ℝ → ℝ) (h0 : ∀ x, f 0 x = 2) (h1 : ∀ x, f 1 x = x)
    (h : ∀ n ≥ 1, ∀ x, f (n + 1) x = x * f n x - f (n - 1) x) :
    f 2 = fun x => x ^ 2 - 2 := by
  sorry

-- Geometric sequence.
theorem geometric_sum (a : ℕ → ℝ) (r : ℝ) (hr : r ≠ 1) (h : ∀ n, a (n + 1) = r * a n) (n : ℕ) :
    ∑ i ∈ Finset.range n, a i = a 0 * (r ^ n - 1) / (r - 1) := by
  sorry
```

### 3.6 Functional equations and "find all" problems

Three standard encodings. All use plain functions `f : ℝ → ℝ`.

```lean
import Mathlib

-- (1) Hypotheses on f, conclusion about the form of f.
theorem additive_monotone (f : ℝ → ℝ) (hf : ∀ x y, f (x + y) = f x + f y) (hmono : Monotone f) :
    ∃ c : ℝ, ∀ x, f x = c * x := by
  sorry

-- (2) "Find all functions" as a set equality: the answer set is written explicitly.
theorem find_all_functions :
    {f : ℝ → ℝ | ∀ x, 2 * f x + f (1 - x) = x ^ 2} = {f | ∀ x, f x = (x ^ 2 + 2 * x - 1) / 3} := by
  sorry

-- (3) Same with ↔ for every f (no set-builder).
theorem find_all_functions' (f : ℝ → ℝ) :
    (∀ x, 2 * f x + f (1 - x) = x ^ 2) ↔ ∀ x, f x = (x ^ 2 + 2 * x - 1) / 3 := by
  sorry

-- Functions on the naturals; an equation using composition and iterates.
theorem nat_functional (f : ℕ → ℕ) (hf : ∀ n, f (f n) = n + 2) : ∀ n, f (n + 2) = f n + 2 := by
  sorry
theorem nat_iterate (f : ℕ → ℕ) (hf : ∀ n, f^[2] n = n + 2) : ∀ n, f (n + 2) = f n + 2 := by
  sorry

-- Several variables, injectivity as a hypothesis.
theorem two_variable_equation (f : ℝ → ℝ) (hinj : Function.Injective f)
    (h : ∀ x y, f (x + f y) = f x + y) : f 0 = 0 := by
  sorry
```

If the answer is *unknown* to the formalizer (the problem says "find all f" and you are not meant to give the answer), use the placeholder pattern in Section 3.8.

### 3.7 Divisibility, gcd, primes, uniqueness, infinitude

```lean
import Mathlib

open scoped Nat

-- gcd of two naturals and divisibility (note ∣ is typed \mid).
theorem gcd_divides_two (n : ℕ) (hn : 0 < n) : Nat.gcd (n ^ 2 + 1) (n + 1) ∣ 2 := by
  sorry

-- gcd over the integers has type ℕ.
theorem int_gcd_example (a b : ℤ) (h : Int.gcd a b = 1) : IsCoprime a b := by
  sorry

-- Factorials with the Nat scope; (n + 1)! needs the parentheses.
theorem factorial_example (n : ℕ) : (n + 1)! = (n + 1) * n ! := by
  sorry

-- Exists-unique over the reals.
theorem unique_cube_root : ∃! x : ℝ, x ^ 3 = 27 := by
  sorry

-- An infinite set: Set.Infinite, with a set-builder for the elements.
theorem infinitely_many_n : {n : ℕ | 0 < n ∧ 5 ∣ n ^ 2 + 1}.Infinite := by
  sorry

-- A decomposition as a product of two positive integers, each larger than a given bound.
theorem factorization_into_large_factors :
    ∃ a b : ℕ, a * b = 2 ^ 40 - 1 ∧ 1000 < a ∧ 1000 < b := by
  sorry

-- Primes and modular arithmetic.
theorem prime_mod (p : ℕ) (hp : p.Prime) (h : p ≠ 2) : p % 2 = 1 := by
  sorry

theorem modular_example (n : ℤ) (h : n ≡ 3 [ZMOD 7]) : n ^ 2 ≡ 2 [ZMOD 7] := by
  sorry

-- Digits.
theorem digit_sum_example : (Nat.digits 10 (2 ^ 20)).sum = 31 := by
  sorry
```

### 3.8 "Find the value" and answer placeholders

Many problems ask for a value or a set. Standard encodings:

```lean
import Mathlib

-- Answer known: state the value directly.
theorem value_example (x y : ℝ) (h₁ : x + y = 5) (h₂ : x * y = 6) : x ^ 2 + y ^ 2 = 13 := by
  sorry

-- Answer to be filled in: an `abbrev` placeholder of the right type, then the statement with it.
abbrev answer_value : ℝ := sorry

theorem value_placeholder (x y : ℝ) (h₁ : x + y = 5) (h₂ : x * y = 6) :
    x ^ 3 + y ^ 3 = answer_value := by
  sorry

-- Set of all solutions of a system, as a subset of ℝ × ℝ, with a placeholder answer set.
abbrev answer_set : Set (ℝ × ℝ) := sorry

theorem solutions_of_system :
    {p : ℝ × ℝ | p.1 + p.2 = 3 ∧ p.1 * p.2 = 2} = answer_set := by
  sorry

-- Minimum value: IsLeast on the set of attained values.
theorem minimum_value :
    IsLeast {y : ℝ | ∃ x : ℝ, 0 < x ∧ y = x + 4 / x} 4 := by
  sorry

-- Maximum: IsGreatest.  Supremum: sSup.
theorem maximum_value :
    IsGreatest {y : ℝ | ∃ x : ℝ, y = x * (1 - x)} (1 / 4) := by
  sorry

-- Yes/no questions: state the answer you believe as a Prop, or use ↔ with the decision.
-- Whether positive a, b, c can be the sides of a triangle: strict triangle inequalities.
theorem triangle_possible (a b c : ℝ) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c)
    (h : a ^ 2 + b ^ 2 = c ^ 2) :
    a + b > c ∧ b + c > a ∧ c + a > b := by
  sorry

-- Expressing one quantity in terms of others: an equation with the explicit formula.
theorem express_difference (a : ℕ → ℝ) (d : ℝ) (h : ∀ n, a (n + 1) = a n + d)
    (hx : a 3 = 7) (hy : a 5 = 11) : d = 2 := by
  sorry
```

Note: `abbrev answer_value : ℝ := sorry` is a legitimate Lean declaration; it yields a `sorry` warning.

### 3.9 Complex numbers and fixed-size tuples

```lean
import Mathlib

-- Unit modulus with the norm (not Complex.abs); real and imaginary parts.
theorem complex_unit (z : ℂ) (hz : ‖z‖ = 1) : z.re ^ 2 + z.im ^ 2 = 1 := by
  sorry

-- A cube root of unity that is not real.
theorem nonreal_root_of_unity : ∃ z : ℂ, z ^ 3 = 1 ∧ z.im ≠ 0 := by
  sorry

-- Real parameters as a pair or a function Fin 3 → ℝ.
theorem fin_tuple (x : Fin 3 → ℝ) (h : ∑ i, x i = 6) (h' : ∀ i, 0 < x i) : x 0 < 6 := by
  sorry
```

---

## 4. Common Pitfalls & Gotchas

### 4.1 Natural-number arithmetic in a real-valued statement
- `ℕ` subtraction truncates: `(3 : ℕ) - 5 = 0`. If a problem writes `n - 1` with `n : ℕ` and `n` can be `0`, add hypothesis `1 ≤ n` or cast first: `((n : ℝ) - 1)`.
- `ℕ` division truncates: `(7 : ℕ) / 2 = 3`. For the real quotient write `(7 : ℝ) / 2`, or cast: `(n : ℝ) / 2`.
- Where the cast goes matters: `((a + b : ℕ) : ℝ)` vs `(a : ℝ) + b` are equal, but `((a / b : ℕ) : ℝ)` and `(a : ℝ) / b` are not.
- Numerals take the type of their context: in `(x : ℝ)`, `1 / 2` means `(1 : ℝ) / 2 = 0.5`; in `(n : ℕ)`, `1 / 2 = 0`. A bare `1 / 2` with no real in sight elaborates in `ℕ`. Always attach `(1 : ℝ)` or put the expression in a real context.
- `2 ^ n` with `n : ℕ` in a real equation is a real power by repeated multiplication; for `(1 : ℝ) / 2 ^ n` the `2` is real.
- Exponent type: `x ^ 2` uses `ℕ` exponent (monoid power). For real exponents use `x ^ (1 / 2 : ℝ)` (rpow, only well behaved for `x ≥ 0`). `x ^ (1 / 2)` with no ascription is `x ^ 0 = 1` if `1 / 2` elaborates in `ℕ`!
- Huge exponents like `2 ^ 2009` are fine in statements; just never ask Lean to evaluate them (`decide`/`norm_num` on large numerals is expensive); statements with `sorry` are unaffected.

### 4.2 Division by zero is silent
`x / 0 = 0` and `0⁻¹ = 0` in `ℝ`. A statement such as `(a ^ 2 + 1) / (b + c) ≥ ...` is well-typed even if `b + c = 0`; therefore include positivity hypotheses (`0 < b`) as in the problem. Likewise `Real.sqrt` of a negative number is `0`, `Real.log` of `0` is `0`, `Real.log (-x) = Real.log x`.

### 4.3 Positivity and "positive real numbers"
Write `(a b c : ℝ) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c)`; do not use subtypes (`ℝ≥0`, `{x // 0 < x}`) unless the problem forces it. "Non-zero" is `a ≠ 0` (not `0 < |a|`, though equivalent). "Positive integers" is `n : ℕ` with `0 < n`, or `n : ℤ` with `0 < n`.

### 4.4 Big-operator pitfalls
- `Finset.range n` is `{0, ..., n - 1}`; `Finset.Icc 1 n` is `{1, ..., n}`. Mismatch of these two is the most common off-by-one error.
- Use `∑ i ∈ s, f i`, not `∑ i in s, f i` (deprecated, emits a warning; may be removed).
- `∑` binds weakly: `∑ i ∈ s, f i + 1` parses as `∑ i ∈ s, (f i + 1)`. Parenthesise: `(∑ i ∈ s, f i) + 1`.
- The summand type determines the sum type: `∑ i ∈ range n, i` is a natural number; `∑ i ∈ range n, (i : ℝ)` is real. Cast **inside** the summand.
- For sums over odd/even indices use a filter (`with Even i`) or a re-indexing (`2 * i + 1`); choose and document the index range explicitly.
- A sum of `n` terms of the pattern `k / (n ^ 2 + k)`: the variable `n` is inside the summand as `(n : ℝ)`; make sure it is cast, otherwise `n ^ 2 + k` is computed in `ℕ` and then divided as naturals.

### 4.5 Polynomials
- `a * X` with `a : ℝ` fails. Use `C a * X`.
- `Polynomial.eval x p` takes the point **first**; `p.eval x` is the dot-notation form with the polynomial first.
- Polynomials over `ℤ` evaluated at reals need `aeval` (or `(p.map (Int.castRingHom ℝ)).eval x`). `eval` only evaluates in the coefficient ring.
- `p.roots` is a `Multiset` and equals `0` for `p = 0`; for statements about "distinct roots" use `p.roots.toFinset` or `p.rootSet ℝ`.
- Roots over a bigger field: write `p.aroots ℂ` or `p.rootSet ℂ` (with `p : ℝ[X]`); `p.roots` for `p : ℝ[X]` lists only real roots.
- The degree is `WithBot ℕ` (so `degree 0 = ⊥`); use `natDegree` for arithmetic, `degree` for "has degree 3".
- Mathematical "polynomial P(x) = x^3 + a x^2 + b" has two readings: as a function `fun x : ℝ => x ^ 3 + a * x ^ 2 + b` or as `Polynomial`. Use plain functions when the problem only evaluates; use `Polynomial` when roots, degree, or "is a polynomial with integer coefficients" matter. Connection statement: `∀ x : ℝ, f x = aeval x p` (`p : ℤ[X]`) says "`f` is an integer-coefficient polynomial function".
- Quantifying over "a polynomial": `∃ p : ℤ[X], ...` or `∀ p : ℝ[X], ...`.
- `Polynomial.Splits` takes the ring hom first in this Mathlib: `Polynomial.Splits (RingHom.id ℝ) p`.

### 4.6 Floor, ceil, fractional part
- `⌊x⌋` is `ℤ`-valued, `⌊x⌋₊` is `ℕ`-valued. Statements like `⌊x⌋ ≤ x` need the cast `(⌊x⌋ : ℝ) ≤ x`; Lean usually inserts it automatically when the other side is real.
- Type ascription on the argument matters: `⌊(2 : ℝ) ^ 100⌋` is fine; `⌊2 ^ 100⌋` may default to `ℕ` and be trivial.
- `Int.fract x = x - ⌊x⌋ ∈ [0, 1)`; for negative `x` it is not `x - ⌈x⌉`. Mathematical `{x}` matches `Int.fract x`.
- Mathematical "[x]" can mean the floor; formalize as `⌊x⌋`.
- `Int.floor` requires `FloorRing`; it is available for `ℝ`, `ℚ`, `ℤ`.

### 4.7 Mathematical notation vs Lean syntax

| Math | Lean |
|---|---|
| `a ∣ b` ("a divides b") | `a ∣ b` (typed `\mid`); ASCII `|` is absolute value |
| `a ≤ x < y < z ≤ c` | `a ≤ x ∧ x < y ∧ y < z ∧ z ≤ c` (a chain like `a ≤ x < y` is **not** valid Lean) |
| `1/2 < S < 1/2 + 1/(2n)` | `1 / 2 < S ∧ S < 1 / 2 + 1 / (2 * n)` with casts |
| `∑_{k=1}^{n}` | `∑ k ∈ Finset.Icc 1 n, ...` |
| `a₁, …, a_n` | `a : ℕ → ℝ` with index range, or `a : Fin n → ℝ` |
| `f(x) = x² + 1` | `fun x => x ^ 2 + 1` or hypothesis `∀ x, f x = x ^ 2 + 1` |
| `x ∈ ℝ` quantified | `∀ x : ℝ, ...` or `(x : ℝ)` as a binder |
| `for all x, y, z in ℝ` | `∀ x y z : ℝ, ...` |
| `there exist unique (a, b)` | `∃! p : ℕ × ℕ, ...` using `p.1`, `p.2` or `∃! ab : ℕ × ℕ, ...` |
| "infinitely many" | `S.Infinite` for a `Set` `S` |
| "`P` (over ℝ) has a non-real root" | `∃ z : ℂ, z.im ≠ 0 ∧ Polynomial.aeval z P = 0` |
| `a = b = c` | `a = b ∧ b = c` |
| `f(1) = 0` | `f 1 = 0` (no parentheses needed) |
| `n!` | `n !` with `open scoped Nat`, or `Nat.factorial n` |
| `x^{2013}` | `x ^ 2013` |
| `[a]` | `⌊a⌋` |
| `{a}` | `Int.fract a` |
| `√x` | `Real.sqrt x` or `√x` |
| `\|x\|` | `|x|` |
| `x ∈ ℕ+` | `0 < x` with `x : ℕ` |
| `mod` | `a % n`, `a ≡ b [MOD n]`, `a ≡ b [ZMOD n]` |
| "triangle with sides a, b, c" | no standalone predicate for numbers: `0 < a ∧ 0 < b ∧ 0 < c ∧ a + b > c ∧ b + c > a ∧ c + a > b` |

Chained comparison caveat: `a < b < c` does not mean what it does on paper and fails to type check; always use `∧`. Likewise `a = b = c` means `(a = b) = c` and fails; use `a = b ∧ b = c`.

### 4.8 Quantifier/binder pitfalls
- `∀ x > 0, P x` expands to `∀ x, x > 0 → P x` and is fine; `∃ x > 0, P x` expands to `∃ x, x > 0 ∧ P x`.
- `∃! x, P x` has type `Prop`; the uniqueness is over the stated type, so ascribe it: `∃! x : ℝ, P x`.
- Ordered pairs: `(a, b)` of type `ℕ × ℕ`; project with `.1`, `.2`; pattern-matching binders such as `∃ a b : ℕ, ...` are easier when uniqueness is not needed. For `∃!`, use `∃! p : ℕ × ℕ, P p.1 p.2`.
- A hypothesis that holds for all `n ≥ 1` can be `∀ n ≥ 1, ...` or `∀ n, 1 ≤ n → ...`. For naturals prefer `0 < n` in hypotheses.

### 4.9 Type class and instance issues
- Missing coercion errors ("type mismatch ... `ℕ` vs `ℝ`") usually mean a numeral-only expression elaborated in `ℕ`. Add `(x : ℝ)` ascriptions at the **outermost** places.
- If a power like `x ^ k` unexpectedly demands `HPow ℝ ℝ ℝ`, the exponent `k` was elaborated as a real; fix its type (`(k : ℕ)`), or write the exponent with an ascription `x ^ (2 : ℕ)`.
- `x ^ n` with `x : ℝ`, `n : ℕ` is `Monoid.npow` (fine). With `n : ℝ` it is `Real.rpow` and requires `Mathlib.Analysis.SpecialFunctions.Pow.Real`.
- `Int.gcd` returns `ℕ`: comparing `Int.gcd a b = 1` is fine; `(Int.gcd a b : ℤ)` needs a cast.
- `(a : ℤ) ∣ b` for `a : ℕ` introduces a cast; if both are naturals write `a ∣ b` in `ℕ`.
- Instance names for generic statements changed (see Section 2.11): use `[Field K] [LinearOrder K] [IsStrictOrderedRing K]`, not `LinearOrderedField K`.
- `DecidableEq`/`Decidable` assumptions for `Finset.filter` are usually found automatically for `ℕ`; for a predicate on `ℝ` use `open Classical in` before the statement (or `Set` and `ncard`).
- `Real.sqrt` and `NNReal.sqrt` both exist; unqualified `sqrt` with `open Nat Real` is ambiguous (see Section 1.3).
- `Set.ncard S` equals `0` for infinite `S`; to say "exactly 2 solutions" for a possibly infinite set, additionally state `S.Finite`, or use `S.encard = 2`.
- `Multiset` literals `{1, 2, 3}` require `DecidableEq` of the element type; fine for `ℝ`, `ℂ` (classical instance exists).

### 4.10 Equivalent encodings that help
- "x and y are positive reals with x³ + y ≤ ..." as hypotheses `hx : 0 < x`, `hy : 0 < y`, `h : ...`; the conclusion can be a conjunction `A ∧ B` for "(a) and (b)" parts.
- When a problem has several independent parts (a), (b), state one theorem with a conjunction, or separate theorems.
- Define auxiliary things with `def` or `abbrev` before the theorem; e.g. `def P (a b : ℝ) : ℝ[X] := X ^ 3 + C a * X ^ 2 + C b`. Complete definitions must be provided (no `sorry` body unless an answer placeholder).
- Use `Set` with `{x : ℝ | ...}`; for decidable sets use `Finset`.

---

## 5. Key Files Structure

Only the files relevant to stating algebra problems are shown. All paths are inside `Mathlib/`.

```
Mathlib.lean                                  (imports everything; `import Mathlib`)
Mathlib/
├── Algebra/
│   ├── BigOperators/
│   │   ├── Group/Finset/Defs.lean            (∑ x ∈ s, f x ; ∏ x ∈ s, f x)
│   │   ├── Group/Finset/Basic.lean           (sum_range_succ, prod_range_succ, ...)
│   │   ├── Intervals.lean                    (sums over Icc/Ico; sum_range_id)
│   │   ├── Ring/Finset.lean, Field.lean      (sums in rings/fields)
│   │   └── Fin.lean                          (sums over Fin n)
│   ├── Order/
│   │   ├── BigOperators/{Group,Ring}/Finset.lean   (order lemmas for sums)
│   │   ├── Floor.lean, Floor/{Defs,Ring,Semiring,Div}.lean   (⌊x⌋ ⌈x⌉ ⌊x⌋₊ ⌈x⌉₊, Int.fract)
│   │   ├── Field/Basic.lean, Ring/*.lean     (ordered field / ring facts)
│   │   ├── Group/Unbundled/Abs.lean          (|x| notation), Group/Abs.lean
│   │   ├── Chebyshev.lean, Rearrangement.lean
│   │   └── Archimedean/                      (Archimedean property)
│   ├── Polynomial/
│   │   ├── Basic.lean                        (Polynomial, R[X], X, C, monomial, coeff)
│   │   ├── Eval/Defs.lean                    (eval, eval₂, map, comp, IsRoot)
│   │   ├── Degree/Definitions.lean           (degree, natDegree, leadingCoeff, Monic)
│   │   ├── Roots.lean                        (roots, rootSet, aroots, nthRoots)
│   │   ├── AlgebraMap.lean                   (aeval)
│   │   ├── Derivative.lean, Div.lean, Splits.lean, Monic.lean
│   │   ├── FieldDivision.lean, RingDivision.lean
│   │   └── Coeff.lean, Eval/Coeff.lean
│   ├── MvPolynomial/                         (multivariable polynomials)
│   ├── QuadraticDiscriminant.lean            (discrim, quadratic_eq_zero_iff)
│   ├── GeomSum.lean                          (geometric sums)
│   ├── LinearRecurrence.lean
│   ├── Group/Even.lean, Ring/Parity.lean     (Even, Odd, IsSquare)
│   ├── Ring/Periodic.lean                    (Function.Periodic)
│   ├── Squarefree/Basic.lean
│   └── GCDMonoid/Basic.lean                  (gcd/lcm in general rings)
├── Data/
│   ├── Nat/
│   │   ├── Notation.lean                     (ℕ)
│   │   ├── Factorial/Basic.lean              (n !, ascFactorial, descFactorial)
│   │   ├── Choose/Basic.lean                 (Nat.choose)
│   │   ├── Fib/Basic.lean                    (Nat.fib)
│   │   ├── Prime/{Defs,Basic}.lean           (Nat.Prime)
│   │   ├── GCD/Basic.lean                    (gcd, lcm, Coprime lemmas)
│   │   ├── Digits/Defs.lean                  (Nat.digits)
│   │   ├── Factorization/Defs.lean, PrimeFin.lean   (factorization, primeFactors)
│   │   ├── ModEq.lean                        (a ≡ b [MOD n])
│   │   ├── Totient.lean                      (Nat.totient, φ)
│   │   ├── Sqrt.lean, Squarefree.lean
│   ├── Int/
│   │   ├── Notation.lean                     (ℤ)
│   │   ├── GCD.lean, ModEq.lean (a ≡ b [ZMOD n]), Sqrt.lean, NatAbs.lean
│   ├── Rat/{Init,Defs,Floor}.lean            (ℚ)
│   ├── Real/
│   │   ├── Basic.lean                        (ℝ)
│   │   ├── Sqrt.lean                         (Real.sqrt, √)
│   │   ├── Irrational.lean, Archimedean.lean
│   │   └── Pi/                               (Real.pi bounds)
│   ├── Complex/
│   │   ├── Basic.lean, Norm.lean             (ℂ, re, im, norm)
│   │   ├── Exponential.lean, Trigonometric.lean   (Real.exp / sin / cos / sinh / cosh)
│   ├── NNReal/Defs.lean                      (ℝ≥0)
│   ├── Finset/{Range,Card,Filter,Image,Interval,...}.lean
│   ├── Set/{Basic,Card,Finite/Basic}.lean    (Set.ncard, Set.Infinite)
│   ├── Finite/Defs.lean                      (Set.Infinite, Infinite)
│   ├── ZMod/{Defs,Basic}.lean
│   └── PNat/, Fin/                           (ℕ+, Fin n)
├── Order/
│   ├── Interval/Finset/{Defs,Nat}.lean       (Finset.Icc, Ico, Ioc, Ioo)
│   ├── Bounds/Defs.lean                      (IsLeast, IsGreatest, upperBounds)
│   └── Monotone/Defs.lean                    (Monotone, StrictMono, ...)
├── Analysis/
│   ├── SpecialFunctions/
│   │   ├── Pow/Real.lean                     (x ^ (y : ℝ) rpow)
│   │   ├── Log/{Basic,Base}.lean             (Real.log, Real.logb)
│   │   ├── Exp.lean
│   │   └── Trigonometric/{Basic,Arctan}.lean (π, Real.arctan)
│   ├── Complex/Basic.lean
│   ├── MeanInequalities.lean, MeanInequalitiesPow.lean
│   ├── Convex/Function.lean                  (ConvexOn, ConcaveOn)
│   └── SpecificLimits/Basic.lean
├── NumberTheory/
│   ├── Divisors.lean                         (Nat.divisors, properDivisors)
│   ├── ArithmeticFunction.lean               (σ, μ, Ω, ω, ζ)
│   ├── Padics/PadicVal/Defs.lean             (padicValNat)
│   ├── PythagoreanTriples.lean, Pell.lean, Zsqrtd/Basic.lean
│   └── Fermat.lean, Wilson.lean, LucasLehmer.lean (named theorems/statements)
├── Logic/Function/Iterate.lean               (f^[n])
├── RingTheory/Polynomial/Chebyshev.lean      (Polynomial.Chebyshev.T)
└── Tactic/                                   (not needed for statements)
```
