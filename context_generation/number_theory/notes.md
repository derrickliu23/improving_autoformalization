# Notes (number theory documentation)

## Keywords from the samples
- divisibility (∣), "divides", gcd, lcm, coprime, prime / triples of primes, natural / positive integers
- congruence mod n, ZMod, remainders, odd/even, perfect square, sum of two/three/four squares, squarefree
- inequalities and equalities in integers; "find all (a,b,c)" => Set equality; "number of" => Finset.card / Set.ncard
- ordered tuples a ≤ b ≤ c, a < b < c; strictly increasing; ℕ vs ℕ+ vs ℤ
- floor (⌊x⌋, ⌊x⌋₊), real sqrt, Nat.sqrt, division of reals/rationals (1/a = 1/b + 1/c), absolute value |m - n|
- factorial a!, powers 3^d, x^31, digit sum S(n), base 10, Nat.digits
- infinitely many (Set.Infinite), existence (∃), maximum possible value (IsGreatest), sums over ranges (∑ i ∈ Finset.Icc 1 n)
- grid / n×n array of ±1, row/column products (Fin n, Matrix, ∏, ∑)
- functions f : ℕ → ℕ, multiplicative, divisibility conditions f(m)+f(n), f n = n^k
- finite families of integers m_i, n_i (Fin r → ℤ), pairs i<j
- defining a property ("call n faithful if ...") => def ... : Prop
- right-angled triangle as Pythagorean relation, sums of squares l²+m²
- "Determine ... when equality holds" => iff / set characterisation

## Verified facts (grepped in ./mathlib)
- Notation: [MOD n], [ZMOD n] global; `n !` scoped in Nat; φ scoped Nat; ⌊⌋₊ ⌊⌋ global; √ global (Real.sqrt); `#s` scoped Finset; ∑ ∏ global; ℤ√d global; ℕ+ global
- ArithmeticFunction: σ ω Ω μ ζ scoped in ArithmeticFunction (σ also via ArithmeticFunction.sigma)
- J(a | b) scoped NumberTheorySymbols; π scoped Nat.Prime
- Nat.fermatNumber, mersenne (root), primorial (root, local notation n#), harmonic (root)
