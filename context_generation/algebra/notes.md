# Notes (algebra documentation job)

## Keywords extracted from the sample problems
- finite sums / products with variable bounds (1..n, 1..2n, odd/even index subsets), `∑ ... ∈ Finset.Icc`, `Finset.range`, `Finset.prod`
- inequalities of positive reals (strict, non-strict, double inequalities, symmetric cyclic sums, constraints a*b*c=1)
- fractions / reciprocals / division by zero conventions, powers (nat exponent 2,3,4,5,6; huge exponents 2008, 2009, 2013)
- natural / integer / real / rational / complex types and casts (ℕ → ℝ, ℤ → ℝ)
- polynomials with real or integer coefficients: eval at a point, common value of several polynomials, roots,
  roots of one polynomial = squares / reciprocals of roots of another, non-real roots, sum of roots,
  "is a polynomial with integer coefficients"
- gcd of two integer values, factorials, product of two positive integers each larger than a bound
- arithmetic progression with common difference, sum of terms at odd / even indices, express one quantity in terms of others
- floor function [a], fractional part {a}, "a(a - 3{a}) is an integer", infinitely many reals
- unique ordered pair of positive integers (exists unique)
- functional equations f : ℝ → ℝ for all x y z, "find all functions" (set equality / answer predicate)
- recursively defined sequence of functions f_n(x), indices n >= 1
- triangle side lengths question (yes/no, "can a,b,c be sides of a triangle")
- strict chains a <= x < y < z <= c, equality of triples, sums and products of triples equal
- "find the value of" (numeric answer), "find all real numbers x y satisfying ..." (solution sets in ℝ × ℝ)
- parity of expressions / integrality (∃ k : ℤ, ...), sets being infinite

## Patterns to cover
point on segment / parallel / perpendicular are NOT needed here (pure algebra), but triangle-existence by inequalities is.
Answer placeholders: `abbrev answer : ℝ := sorry`, `Set` equality, `IsLeast`, `IsGreatest`.

## Verified in the provided Mathlib tree (facts used in algebra.md)
- Big operators: `∑ x ∈ s, f x` global notation (Mathlib/Algebra/BigOperators/Group/Finset/Defs.lean); `∑ x in s` deprecated; no `open BigOperators` needed
- `#s` for Finset.card is `scoped` in Finset (open Finset or open scoped Finset)
- `n !` is `scoped[Nat]`; `φ` scoped[Nat]; `π` scoped[Real]; `ℝ≥0` scoped[NNReal]; `R[X]` scoped[Polynomial]
- Global: ℕ ℤ ℚ ℝ ℂ ℕ+, `√x`, `⌊x⌋` `⌈x⌉` `⌊x⌋₊` `⌈x⌉₊`, `a ≡ b [MOD n]`, `a ≡ b [ZMOD n]`, `f^[n]`, `|x|`
- `Polynomial.Splits i f` still takes a ring hom `i`; `LinearOrderedField` is gone; use `[Field K] [LinearOrder K] [IsStrictOrderedRing K]`
- `Complex.abs` deprecated: use `‖z‖`
- Real.sin/cos/exp live in Data/Complex/Trigonometric.lean and Exponential.lean
