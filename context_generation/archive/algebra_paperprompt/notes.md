# Notes (algebra docs agent)

## Keywords extracted from the sample problems

Numbers / types
- natural number n > 1, positive integer, positive real, non-zero real, integers, real numbers ℝ, ℕ, ℤ, ℂ (non-real roots)
- exponent: n^2, 3^2008, 4^2009, 2009^182, a^2013 (Monoid.npow ℕ exponent), cubes, 4th, 5th powers
- division: 1/(n^2+1) (ℝ division!), 1/2 < ..., fractions; natural-number division pitfall
- factorial 2013! (Nat.factorial, notation `n !` with `open Nat`)
- floor [a] greatest integer (Int.floor ⌊a⌋, Nat.floor), fractional part {a} (Int.fract), (ceil)
- positive integers a,b pairs (ordered pair ℕ × ℕ), unique existence ∃!
- infinitely many (Set.Infinite), integer-valued: ∃ k : ℤ, x = k  (or `(k : ℝ)`), not integers ¬ ∃ k : ℤ, a = k
- written as product of two positive integers each larger than ...: ∃ a b : ℕ, a*b = ... ∧ a > .. ∧ b > ...
- gcd of P(2013!+1) and Q(2013!+1) (Int.gcd / Nat.gcd / GCDMonoid.gcd)

Sums / products / sequences
- sum 1/(n^2+1) + ... + n/(n^2+n)   => Finset.sum over Finset.Icc 1 n / Finset.range
- a_1^2 + a_3^2 + ... + a_{2n-1}^2 (odd indices) / even indices => Finset.sum over range n with a (2*i+1)
- arithmetic progression with common difference d (a : ℕ → ℝ, ∀ i, a (i+1) = a i + d)
- recursively defined sequence/functions f_0 = 1, f_1 = x, f_n^2 - 1 = f_{n+1} f_{n-1}   => f : ℕ → ℝ → ℝ
- "each f_n(x) is a polynomial with integer coefficients" => ∃ p : Polynomial ℤ, ∀ x, f n x = p.eval x  (or Polynomial.aeval / map (Int.castRingHom ℝ))
- sum of all the non-real roots

Polynomials
- P(x)=ax²-bx-c quadratic polynomials; P(α) (eval), roots, "roots of g are squares of roots of f"
- Polynomial ℝ / ℤ, Polynomial.eval, Polynomial.X, Polynomial.C, Polynomial.roots (Multiset), Polynomial.rootSet, aeval, degree, natDegree
- equation having at least one non-real root => ∃ z : ℂ, z.im ≠ 0 ∧ aeval / eval₂
- real root α of x^5 - x^3 + x - 2 = 0
- reciprocals of roots
- sum of all non-real roots (Finset.sum / Multiset.sum / over rootSet)

Functions
- Find all functions f : ℝ → ℝ such that ... for all x y z (functional equation; "determine set": `{f | ...} = {...}` or answer abbrev)
- f(x² + y f(z)) = x f(x) + z f(y)
- f(x+y)f(x-y) = (f x + f y)^2 - 4 x^2 f y

Inequalities / equalities
- ≤, <, ≥, >, ≠, abs possibly, bounds
- symmetric inequalities in three variables, cyclic sums, a/(1+b)+b/(1+c)+c/(1+a)=1, abc=1
- (a-b)(a-c) denominators nonzero (a ≠ b)
- "Can a,b,c be sides of triangle?" => triangle inequality a+b>c ∧ ..., answer true/false (determine)
- a ≤ x < y < z ≤ c ordering chain
- Find the value (answer): a^2013+b^2013+c^2013 = ?  => answer placed in statement (`= answer`), or abbrev / sorry
- Express d in terms of x,y,z,n => d = (y-x)/(...) style closed form
- "Find all real x, y such that..." => set equality {(x,y) | ...} = {...}
- "Prove that for every n there exists a unique (a,b)" => ∃! p : ℕ × ℕ
- ∃ infinitely many => {a : ℝ | ...}.Infinite
- Real.sqrt, rpow (maybe), Finset.prod, Finset.Icc, Finset.range, Nat.cast coercions, ((n:ℕ):ℝ)
- greatest integer not exceeding

## Plan
Verify each path & name inside the mathlib copy; check notations (open scoped BigOperators; ∑ x ∈ s, f x in this version; Nat.factorial notation `n !` scoped in Nat; Int.fract; Polynomial notation `ℝ[X]` scoped Polynomial).

## Verified facts (source: mathlib/Mathlib, rev f858fcc3, Lean v4.22.0-rc3)
- No built Mathlib for 4.22 on machine -> examples NOT machine-checked; verified names/notation by reading source.
- Big operators: `∑ x ∈ s, f x` (global syntax, Algebra/BigOperators/Group/Finset/Defs.lean); `∑ x in s` deprecated; body is term:67 (so `∑ i ∈ s, a + b` = (∑ a) + b).
- Nat.factorial notation `n !` / `(n)!` is `scoped` in `Nat` (open Nat). Use `Nat.factorial 2013` to be safe.
- Floor notation `⌊a⌋` `⌈a⌉` (Int, ℤ-valued) and `⌊a⌋₊` `⌈a⌉₊` (Nat) are global (Algebra/Order/Floor/Defs.lean). `Int.fract a` has NO {a} notation. FloorRing ℝ instance in Data/Real/Archimedean.lean.
- `√x` is global prefix for Real.sqrt (Data/Real/Sqrt.lean). `π` is scoped in Real. `|x|` global abs macro.
- `ℝ[X]` is `scoped[Polynomial]`; `Polynomial.eval x p` (x first!), `p.eval x`; `Polynomial.aeval x p`; `Polynomial.roots p : Multiset R`; `Polynomial.aroots p S : Multiset S`; `Polynomial.rootSet p S : Set S`; `IsRoot p a ↔ p.eval a = 0`; `Polynomial.map f p`; `Polynomial.C`, `X`, `degree`, `natDegree`, `coeff`, `derivative`, `comp`, `Monic`, `Splits`.
- ℂ notation global; Complex.re/im; `Complex.I`; DecidableEq ℂ is classical instance; Real decidableEq instance exists.
- `Set.Infinite` defined in Data/Finite/Defs.lean; `Set.ncard`, `Set.encard` in Data/Set/Card.lean.
- IsLeast, IsGreatest in Order/Bounds/Defs.lean.
- Arithmetic progression: no general def for sequences (only ThreeAPFree etc) -> define by hypothesis a (i+1) = a i + d.
- Missing paths (don't use): Mathlib.Algebra.ArithMean, Mathlib.Data.Nat.Digits (now Digits.Defs), Mathlib.Data.Set.Finite (now directory), Analysis.SpecialFunctions.Pow.NNRpow (now NNReal).
- Worked answers (by hand): g roots = squares of f roots => a=-1,b=1,c=-1, sum=-1; gcd problem => a=b=1, gcd=3; x²+2y²+1/2 ≤ x(2y+1) <=> (x,y)=(1,1/2); a²+5b²+4c²-4ab-4bc=(a-2b)²+(b-2c)² => a=4c,b=2c not triangle.
