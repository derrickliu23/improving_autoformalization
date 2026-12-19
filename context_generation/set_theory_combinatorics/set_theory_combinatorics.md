# Lean 4 Mathlib Cheat Sheet: Autoformalizing Set Theory & Combinatorics Problem Statements

Scope: writing the *statement* of olympiad-style set theory and combinatorics problems (counting, subsets, digits,
residues, circular arrangements, grids/arrays, iterated maps, processes and moves, extremal "smallest/largest" questions).
Proof tactics are deliberately ignored; every example ends in `sorry`.

Topics covered, extracted from the problem statements this guide targets: subsets of `{1,...,n}`, intersections / unions /
emptiness, counting ordered and unordered pairs/triples of sets, powersets, cardinalities, sums over sets, divisibility and
congruences (mod 3, mod 12, ...), objects on a circle (adjacent / equally spaced / opposite), choosing `k` objects, decimal
digits and parity of digits, `n x n` arrays with monotone rows/columns, picking sub-collections from a set of integers,
functions `ℕ → ℕ` defined by cases and their iterates `T^k`, "there exists k", counting a level set and recurrences between
the counts, processes with moves (chips, apples, coins) and "the process terminates", sets of digits, "smallest possible
size", "maximum and minimum possible value", regular polygons with vertex labels, inequality bounds on sums.

---

## 1. Installation & Import

### 1.1 The one-line import (recommended)

```lean
import Mathlib
```

This brings in everything below. For statement-writing it is the safest choice: you cannot "forget" an import. The file
`Mathlib.lean` at the root of the tree simply imports every module.

If you prefer fine-grained imports (faster to elaborate), these are the module paths that exist in this version of
Mathlib and that matter for set theory / combinatorics statements:

| Need | Import |
|---|---|
| `Set`, `∈ ⊆ ∩ ∪ \ ᶜ`, set-builder, `Set.image`, `Set.preimage`, `⋃`, `⋂` | `Mathlib.Data.Set.Basic`, `Mathlib.Data.Set.Lattice`, `Mathlib.Data.Set.Image` |
| `Finset`, `Finset.card`, `Finset.filter`, `Finset.image`, `Finset.range`, `Finset.univ` | `Mathlib.Data.Finset.Basic`, `Mathlib.Data.Finset.Card`, `Mathlib.Data.Finset.Filter`, `Mathlib.Data.Finset.Image`, `Mathlib.Data.Finset.Range` |
| `Finset.powerset`, `Finset.powersetCard` | `Mathlib.Data.Finset.Powerset` |
| `Finset.Icc / Ico / Ioc / Ioo` on `ℕ`, `ℤ`, `Fin n` | `Mathlib.Order.Interval.Finset.Defs`, `Mathlib.Order.Interval.Finset.Nat`, `Mathlib.Data.Int.Interval` |
| `Fintype`, `Fintype.card`, `Finset.univ` | `Mathlib.Data.Fintype.Basic`, `Mathlib.Data.Fintype.Card`, `Mathlib.Data.Fintype.Powerset`, `Mathlib.Data.Fintype.Perm`, `Mathlib.Data.Fintype.CardEmbedding`, `Mathlib.Data.Fintype.BigOperators` |
| `Set.ncard`, `Set.encard` | `Mathlib.Data.Set.Card` |
| `Nat.card`, `Nat.card_eq_fintype_card` | `Mathlib.SetTheory.Cardinal.Finite` |
| `Cardinal`, `#α`, `ℵ₀`, `𝔠` | `Mathlib.SetTheory.Cardinal.Basic`, `Mathlib.SetTheory.Cardinal.Continuum`, `Mathlib.SetTheory.Cardinal.Aleph` |
| `Ordinal`, ZFC sets, games | `Mathlib.SetTheory.Ordinal.Basic`, `Mathlib.SetTheory.ZFC.Basic`, `Mathlib.SetTheory.PGame.Basic` |
| `∑ i ∈ s, f i`, `∏ i ∈ s, f i` | `Mathlib.Algebra.BigOperators.Group.Finset.Defs` (and `.Basic`) |
| `∑ i ∈ Finset.range n, ...` lemmas | `Mathlib.Algebra.BigOperators.Intervals` |
| `Nat.choose`, `Nat.factorial`, `Nat.descFactorial`, `Nat.centralBinom`, `Nat.multinomial` | `Mathlib.Data.Nat.Choose.Basic`, `Mathlib.Data.Nat.Factorial.Basic`, `Mathlib.Data.Nat.Choose.Central`, `Mathlib.Data.Nat.Choose.Multinomial` |
| `Nat.digits`, `Nat.ofDigits` | `Mathlib.Data.Nat.Digits.Defs` (lemmas in `.Lemmas`) |
| `a ≡ b [MOD n]` | `Mathlib.Data.Nat.ModEq` |
| `a ≡ b [ZMOD n]` | `Mathlib.Data.Int.ModEq` |
| `ZMod n` (integers mod n; "circle of n positions") | `Mathlib.Data.ZMod.Defs`, `Mathlib.Data.ZMod.Basic` |
| `Nat.Prime`, `Nat.divisors`, `Nat.totient`, `Nat.gcd` | `Mathlib.Data.Nat.Prime.Defs`, `Mathlib.NumberTheory.Divisors`, `Mathlib.Data.Nat.Totient` |
| `Even`, `Odd` | `Mathlib.Algebra.Group.Even`, `Mathlib.Algebra.Ring.Parity` (decidable instances: `Mathlib.Algebra.Group.Nat.Even`) |
| `f^[n]` (n-th iterate) | `Mathlib.Logic.Function.Iterate` |
| `Equiv`, `Equiv.Perm`, `Function.Embedding` | `Mathlib.Logic.Equiv.Defs`, `Mathlib.GroupTheory.Perm.Basic`, `Mathlib.Logic.Embedding.Basic` |
| `Relation.ReflTransGen`, `Relation.TransGen` | `Mathlib.Logic.Relation` |
| `WellFounded` | `Mathlib.Order.WellFounded` |
| `IsLeast`, `IsGreatest`, `upperBounds`, `lowerBounds` | `Mathlib.Order.Bounds.Defs` |
| `sSup`, `sInf` on `ℕ` | `Mathlib.Data.Nat.Lattice` |
| `Finset.max'`, `Finset.min'`, `Finset.sup`, `Finset.sup'` | `Mathlib.Data.Finset.Max`, `Mathlib.Data.Finset.Lattice.Fold` |
| `IsAntichain`, `IsChain` | `Mathlib.Order.Antichain`, `Mathlib.Order.Chain` |
| `Set.PairwiseDisjoint`, `Set.Pairwise`, `Pairwise` | `Mathlib.Data.Set.Pairwise.Basic`, `Mathlib.Logic.Pairwise` |
| `Finpartition` (partition of a set / finset) | `Mathlib.Order.Partition.Finpartition` |
| `Sym2` (unordered pairs, `s(a, b)`), `Finset.sym2` | `Mathlib.Data.Sym.Sym2`, `Mathlib.Data.Finset.Sym`, `Mathlib.Data.Sym.Card` |
| `Matrix` | `Mathlib.Data.Matrix.Defs` (and `Basic`) |
| `List`, `List.Nodup`, `List.Perm`, `List.Sublist`, `List.Chain'` | `Mathlib.Data.List.Basic`, `Mathlib.Data.List.Nodup`, `Mathlib.Data.List.Chain`, `Mathlib.Data.List.Sort` |
| Pigeonhole | `Mathlib.Combinatorics.Pigeonhole`, `Mathlib.Data.Fintype.Pigeonhole` |
| Double counting | `Mathlib.Combinatorics.Enumerative.DoubleCounting` |
| Inclusion-exclusion | `Mathlib.Combinatorics.Enumerative.InclusionExclusion` |
| Derangements | `Mathlib.Combinatorics.Derangements.Basic`, `.Finite` |
| Catalan numbers, Dyck words | `Mathlib.Combinatorics.Enumerative.Catalan`, `.DyckWord` |
| Integer partitions, compositions, Bell numbers | `Mathlib.Combinatorics.Enumerative.Partition`, `.Composition`, `.Bell` |
| Set families: shadow, antichains (Sperner), intersecting families, Kleitman, VC/shattering, compressions | `Mathlib.Combinatorics.SetFamily.*` |
| Hall's marriage theorem | `Mathlib.Combinatorics.Hall.Basic`, `.Finite` |
| Simple graphs (cycle, path, complete, coloring, cliques, degrees, Turán) | `Mathlib.Combinatorics.SimpleGraph.*` |
| Erdős–Ginzburg–Ziv, Cauchy–Davenport, Roth, Behrend, 3-AP-free sets | `Mathlib.Combinatorics.Additive.*` |
| Hales–Jewett, Hindman, Schnirelmann density | `Mathlib.Combinatorics.HalesJewett`, `.Hindman`, `.Schnirelmann` |
| Young diagrams and tableaux | `Mathlib.Combinatorics.Young.YoungDiagram`, `.SemistandardTableau` |

### 1.2 Standard header for a statement file

```lean
import Mathlib

open Finset
```

`open Finset` is the single most useful line: it activates the scoped notation `#s` for `Finset.card s`, and lets you write
`range`, `Icc`, `univ`, `powerset`, `powersetCard`, `filter`, `image`, `product`, ... without the `Finset.` prefix.

### 1.3 Namespaces and scoped notations you may need to open

| Symbol / notation | Meaning | How to enable |
|---|---|---|
| `#s` | `Finset.card s` | `open Finset` (scoped in `Finset`). Without it, write `s.card` or `Finset.card s` |
| `∑ x ∈ s, f x`, `∏ x ∈ s, f x` | `Finset.sum`, `Finset.prod` | global; **no `open BigOperators` needed** (it is obsolete) |
| `∑ i : Fin n, f i` | sum over all of a `Fintype` | global |
| `{x ∈ s \| p x}` | `Finset.filter p s` (when `s : Finset _`) | global |
| `s ×ˢ t` | product of two sets / finsets | global |
| `A ∪ B`, `A ∩ B`, `A \ B`, `Aᶜ`, `A ⊆ B`, `A ⊂ B`, `∅`, `{a, b, c}` | set / finset operations | global |
| `𝒫 s` | `Set.powerset s` (set of all subsets), use `Finset.powerset s` / `s.powerset` for finsets | global for `Set` |
| `a ≡ b [MOD n]` | `Nat.ModEq n a b` | global |
| `a ≡ b [ZMOD n]` | `Int.ModEq n a b` | global |
| `a ≡ b [PMOD p]` | `AddCommGroup.ModEq p a b` (generic, e.g. for reals) | global |
| `f^[n]` | `Nat.iterate f n`, the n-fold composition | global |
| `n !` (or `(n)!`) | `Nat.factorial n` | `open Nat` (scoped in `Nat`); `n.factorial` always works |
| `n.choose k` | binomial coefficient `C(n,k)`; there is no `C(n,k)` notation | `Nat.choose n k` |
| `s(a, b)` | the unordered pair `Sym2.mk (a, b)` | global |
| `ℕ`, `ℤ`, `ℚ`, `ℝ`, `ℕ+`, `ℕ∞` | number types | global |
| `[[a, b]]` | `Finset.uIcc a b` | `open scoped FinsetInterval` |
| `A ∆ B` | symmetric difference (`symmDiff`) | `open scoped symmDiff` |
| `A # r` | `Finset.slice A r` (r-element members of a family) | `open Finset` |
| `#α`, `ℵ₀`, `𝔠`, `2 ^ ℵ₀` | `Cardinal.mk α`, `Cardinal.aleph0`, `Cardinal.continuum` | `open Cardinal` (scoped) |
| `ω`, ordinals `o₁ + o₂` | `Ordinal.omega0` | `open Ordinal` |
| `ZMod n` as a ring on `Fin n` | scoped instance `Fin.instCommRing` | `open Fin.CommRing` only if you want a ring structure on `Fin n` itself; **prefer `ZMod n`** |

### 1.4 Do not open conflicting namespaces blindly

* `open Finset` together with `open Set` makes `range`, `Icc`, `image`, `univ`, `powerset`, `filter`, `card`... ambiguous
  (Lean then tries both and often reports "ambiguous, possible interpretations"). Either open only one of them, or write
  `Set.Icc`, `Finset.Icc` explicitly.
* `open Finset` together with `open Cardinal`: both introduce a prefix `#`. Use `open Cardinal in` (placed before the docstring-bearing `theorem`, i.e. the docstring goes after `open ... in`) for the single theorem that
  needs `#α`, or write `Cardinal.mk α` explicitly.
* `open Nat` is convenient (`choose`, `factorial`, `digits`, `sqrt`, `Prime`, `divisors`) but `Nat.Prime` vs `_root_.Prime`
  can become ambiguous. When writing "p is prime" for `p : ℕ`, write `p.Prime` or `Nat.Prime p`.

---

## 2. Available Namespaces and Symbols

### 2.1 Basic types, numerals and coercions

| Lean | Meaning |
|---|---|
| `ℕ` | natural numbers `0,1,2,...` (**starts at 0**; "positive integers" must be said explicitly: `0 < n`, or `ℕ+`, or `Finset.Icc 1 n`) |
| `ℤ`, `ℚ`, `ℝ` | integers, rationals, reals |
| `ℕ+` (`PNat`) | positive naturals, `n.val : ℕ` |
| `Fin n` | `{0,...,n-1}`, a type with `n` elements; `i.val : ℕ` (`(i : ℕ)` also works via coercion) |
| `ZMod n` | integers modulo `n`; for `n ≥ 1` it is a finite commutative ring whose elements are residues. `ZMod 0 = ℤ` |
| `Bool`, `Prop`, `Unit` | two-valued types |
| `(n : ℤ)`, `(n : ℝ)`, `((n : ℕ) : ZMod m)` | type casts (`Nat.cast`); write them explicitly when mixing |
| `x.val` / `ZMod.val x` | representative in `{0..n-1}` of `x : ZMod n` (as ℕ) |
| `Fin.castSucc`, `Fin.succ`, `Fin.last n`, `Fin.rev`, `Fin.val` | structure of `Fin (n+1)` |

Natural-number arithmetic is **truncated**: `3 - 5 = 0` in `ℕ`, `7 / 2 = 3`. For genuine subtraction/division state the
problem in `ℤ`, `ℚ` or `ℝ` and cast: `((n : ℚ) / 3) * ((n : ℚ)^2 - 3 * n + 5)`.

### 2.2 Sets (`Set α`) – possibly infinite collections

`Set α` is `α → Prop`.

| Concept | Lean |
|---|---|
| membership, subset, strict subset | `x ∈ A`, `A ⊆ B`, `A ⊂ B` |
| empty / universal set | `(∅ : Set α)`, `(Set.univ : Set α)` |
| singleton, pair, explicit | `{a}`, `{a, b}`, `{1, 2, 3}` (type ascription needed: `({1, 2, 3} : Set ℕ)`) |
| set-builder | `{x : ℕ \| x < 10 ∧ Even x}`, `{x ∈ A \| p x}` (binder form) |
| union, intersection, difference, complement | `A ∪ B`, `A ∩ B`, `A \ B`, `Aᶜ` |
| symmetric difference | `symmDiff A B` (with `open scoped symmDiff`, `A ∆ B`) |
| disjoint | `Disjoint A B` (means `A ∩ B = ∅`) |
| intersection non-empty | `(A ∩ B).Nonempty`, or `A ∩ B ≠ ∅` |
| nonempty | `A.Nonempty` (i.e. `∃ x, x ∈ A`) |
| indexed union / intersection | `⋃ i, A i`, `⋂ i, A i`, `⋃ i ∈ s, A i`, `⋃ i : Fin n, A i` |
| image / preimage | `f '' A`, `f ⁻¹' B` |
| range of a function | `Set.range f` |
| product | `A ×ˢ B : Set (α × β)` |
| intervals | `Set.Icc a b`, `Set.Ico a b`, `Set.Ioc a b`, `Set.Ioo a b`, `Set.Ici a`, `Set.Iic a`, `Set.Ioi a`, `Set.Iio a` |
| set of all subsets | `𝒫 A : Set (Set α)` or `Set.powerset A` |
| finiteness | `A.Finite`, `A.Infinite`, `Set.Countable A` |
| pairwise disjoint family | `Set.PairwiseDisjoint (s : Set ι) (f : ι → Set α)`, e.g. `Set.PairwiseDisjoint ↑S id` |
| pairwise relation | `Set.Pairwise A r` , `A.Pairwise (· ≠ ·)` |
| `f` injective on `A` etc | `Set.InjOn f A`, `Set.SurjOn f A B`, `Set.BijOn f A B`, `Set.MapsTo f A B` |
| indicator function | `Set.indicator A f` |
| covers / partitions | `⋃ i, A i = Set.univ` and `Pairwise (Function.onFun Disjoint A)` or `Set.PairwiseDisjoint Set.univ A` |

### 2.3 Finsets (`Finset α`) – finite sets with computable operations

A `Finset α` is a finite set with decidable-equality-friendly operations. This is what you want for most counting problems.

| Concept | Lean |
|---|---|
| explicit | `({1, 2, 3} : Finset ℕ)`, `{a, b}` (needs `DecidableEq α`) |
| `{0,1,...,n-1}` | `Finset.range n` |
| `{a,...,b}` closed interval | `Finset.Icc a b` (so `{1,...,n}` is `Finset.Icc 1 n`) |
| half-open | `Finset.Ico a b` = `{a,...,b-1}`, `Finset.Ioc a b`, `Finset.Ioo a b` |
| `{0..n}` | `Finset.Iic n` (for ℕ), also `Finset.range (n+1)` |
| all elements of a finite type | `Finset.univ : Finset (Fin n)` (needs `Fintype`) |
| union, inter, diff | `s ∪ t`, `s ∩ t`, `s \ t`, `sᶜ` (complement in a `Fintype`) |
| filter by property | `{x ∈ s \| p x}` or `s.filter (fun x => p x)` (needs `DecidablePred p`) |
| image / map | `s.image f` (needs `DecidableEq β`), `s.map ⟨f, hf⟩` |
| powerset (all subsets) | `s.powerset`, `Finset.powerset s : Finset (Finset α)` |
| subsets of size `k` | `s.powersetCard k` = `Finset.powersetCard k s` |
| pairs / product | `s ×ˢ t : Finset (α × β)` |
| diagonal, off-diagonal | `s.diag`, `s.offDiag` (ordered pairs with `a ≠ b`) |
| unordered pairs | `s.sym2 : Finset (Sym2 α)` (includes diagonal pairs `s(a,a)`); `powersetCard 2 s` for 2-element subsets |
| indexed union | `s.biUnion f` (`⋃` of the finsets `f i`, `i ∈ s`) |
| sigma / dependent product | `s.sigma t`, `Fintype.piFinset t` (all functions `f` with `f i ∈ t i`) |
| pairs summing to `n` | `Finset.antidiagonal n : Finset (ℕ × ℕ)`, `Finset.Nat.antidiagonal` family; `mem_antidiagonal : p ∈ antidiagonal n ↔ p.1 + p.2 = n` |
| cast to Set | `(s : Set α)` (coercion `↑s`), `Finset.coe_*` lemmas |
| to Finset from Set | `A.toFinset` (needs `Fintype ↥A`), `Set.Finite.toFinset` |
| membership, subset | `a ∈ s`, `s ⊆ t`, `s ⊂ t` |
| disjoint, nonempty | `Disjoint s t`, `s.Nonempty`, `s = ∅` |
| max / min of a nonempty finset | `s.max' h`, `s.min' h` (need proof `h : s.Nonempty`), `s.max : WithBot α`, `s.sup f`, `s.sup' h f`, `s.inf'` |
| sort to a list | `Finset.sort`, `Finset.orderEmbOfFin s (h : s.card = k) : Fin k ↪o α` (the k-th smallest element) |
| set family partition | `Finpartition s` |

**Decidability.** Most `Finset` operations need `[DecidableEq α]` and `filter` needs `[DecidablePred p]`. For concrete types
(`ℕ`, `ℤ`, `Fin n`, `ZMod n`, `Bool`, products, `Finset`s of these) the instances are found automatically. If Lean complains
about a missing `Decidable` instance in an abstract situation, add `open Classical in` before the `theorem`, or use `Set` and
`Set.ncard` instead of `Finset`.

### 2.4 Cardinality: which "count" to use

| Object | Cardinality expression | Type | Remarks |
|---|---|---|---|
| `s : Finset α` | `#s` (after `open Finset`), `s.card`, `Finset.card s` | `ℕ` | the standard choice |
| `α` a finite type (`Fintype`) | `Fintype.card α` | `ℕ` | e.g. `Fintype.card (Fin n → Bool)`; needs `[Fintype α]` |
| subtype `{x // p x}` | `Fintype.card {x : α // p x}` | `ℕ` | needs `Fintype` + `DecidablePred p`; Lean finds them for decidable properties on finite types |
| `A : Set α` | `A.ncard` (`Set.ncard A`) | `ℕ` | **returns 0 if `A` is infinite** – only meaningful for finite sets |
| `A : Set α` | `A.encard` (`Set.encard A`) | `ℕ∞` | `⊤` if infinite; compare with `(n : ℕ∞)` |
| any type `α` | `Nat.card α` | `ℕ` | 0 if infinite; `Nat.card_eq_fintype_card` converts |
| any type | `Cardinal.mk α` written `#α` (with `open Cardinal`) | `Cardinal` | for infinite cardinalities: `#ℕ = ℵ₀` (`Cardinal.mk_nat`), `#(Set ℕ) = 2 ^ ℵ₀` (`Cardinal.mk_set`) |

Typical translations:

* "the number of subsets of `S` with property P" → `#{A ∈ S.powerset | P A}` (S a `Finset`).
* "the number of k-element subsets of `S`" → `#(S.powersetCard k)`  (= `Nat.choose #S k`, lemma `Finset.card_powersetCard`).
* "the number of functions from X to Y" → `Fintype.card (X → Y)` (= `card Y ^ card X`, lemma `Fintype.card_fun`).
* "the number of injective functions" → `Fintype.card (X ↪ Y)` (`Function.Embedding`), lemma `Fintype.card_embedding_eq`
  gives `(card Y).descFactorial (card X)`; or `Fintype.card {f : X → Y // Function.Injective f}`.
* "the number of bijections / permutations / arrangements in a row" → `Fintype.card (Equiv.Perm α)` (= `(card α)!`,
  lemma `Fintype.card_perm`).
* "the number of unordered pairs {A, B}" → `#(S.powersetCard 2)` for 2-element subsets of a finset `S` of objects, or
  `Sym2 α` with `¬ z.IsDiag`.
* "a set with exactly n elements" → `#S = n`, `S.ncard = n`, `Nat.card S = n`.

### 2.5 Important cardinality lemmas (for reference; useful for stating `=` goals and for sanity checks)

In `namespace Finset` (all available after `import Mathlib`):

* `card_range n : #(range n) = n`; `Nat.card_Icc a b : #(Icc a b) = b + 1 - a`; `Nat.card_Ico`, `Nat.card_Ioc`
* `card_powerset s : #s.powerset = 2 ^ #s`; `card_powersetCard k s : #(powersetCard k s) = Nat.choose #s k`
* `card_product s t : #(s ×ˢ t) = #s * #t`
* `card_union_add_card_inter s t : #(s ∪ t) + #(s ∩ t) = #s + #t`; `card_union_le`; `card_union_of_disjoint`; `card_sdiff`
* `card_le_card : s ⊆ t → #s ≤ #t`; `card_image_of_injective`, `card_image_of_injOn`, `card_image_le`
* `card_bij`, `card_nbij`, `card_nbij'` (equal cardinalities via bijection); `card_le_card_of_injOn`
* `card_biUnion` (disjoint union), `card_biUnion_le`; `card_sigma`; `card_eq_sum_card_fiberwise`; `card_eq_sum_card_image`
* `card_eq_one`, `card_eq_two`, `card_eq_three` (explicit descriptions of 1-, 2-, 3-element sets), `one_lt_card`, `card_le_one`
* `exists_subset_card_eq : n ≤ #s → ∃ t ⊆ s, #t = n`
* `card_pos : 0 < #s ↔ s.Nonempty`
* `Finset.exists_ne_map_eq_of_card_lt_of_maps_to (hc : #t < #s) (hf : Set.MapsTo f s t) : ∃ x ∈ s, ∃ y ∈ s, x ≠ y ∧ f x = f y`  (pigeonhole)
* `Finset.card_sym2 s : #s.sym2 = Nat.choose (#s + 1) 2`
* `Finset.inclusion_exclusion_card_biUnion`, `Finset.inclusion_exclusion_card_inf_compl` (inclusion–exclusion)
* `Finset.sum_card_bipartiteAbove_eq_sum_card_bipartiteBelow` (double counting)
* `Finset.card_multiples`, `Nat.Ioc_filter_dvd_card_eq_div : #{x ∈ Ioc 0 n | p ∣ x} = n / p`

Fintype / Nat / Set versions:

* `Fintype.card_fin n`, `Fintype.card_fun`, `Fintype.card_finset : card (Finset α) = 2 ^ card α`, `Fintype.card_perm`,
  `Fintype.card_embedding_eq`, `Fintype.card_subtype`, `Fintype.card_congr`
* `Fintype.exists_ne_map_eq_of_card_lt (f : α → β) (h : card β < card α) : ∃ x y, x ≠ y ∧ f x = f y`
* `Set.ncard_coe_finset`, `Set.ncard_eq_toFinset_card`, `Set.ncard_union_eq`, `Set.ncard_diff`, `Set.ncard_image_of_injOn`,
  `Set.ncard_powerset`, `Set.encard_eq_coe_toFinset_card`
* `Nat.card_eq_fintype_card`, `Cardinal.mk_fintype`

### 2.6 Big operators

* `∑ i ∈ s, f i` (finset `s`), `∑ i : Fin n, f i`, `∑ i ∈ Finset.range n, f i`, `∑ i ∈ Finset.Icc 1 n, f i`
* `∏ i ∈ s, f i`; `s.sum f`, `s.prod f`; `∑ x ∈ s, 1 = #s` (`Finset.card_eq_sum_ones`), `Finset.sum_const`, `Finset.prod_const`
* `∑ i ∈ s with p i, f i` (sum over a filtered set), `∑ x ∈ s, if p x then 1 else 0 = #{x ∈ s | p x}` (`Finset.sum_boole`)
* double sums `∑ i ∈ s, ∑ j ∈ t, f i j`, `∑ p ∈ s ×ˢ t, f p.1 p.2`
* `∑ i ∈ Finset.range n, i = n * (n - 1) / 2` (`Finset.sum_range_id`)
* sums over a list/multiset: `l.sum`, `l.prod`, `Multiset.sum`
* `Finset.sum_le_sum`, `Finset.sum_comm`, `Finset.prod_pow` etc. exist but are proof tools.

### 2.7 Binomial coefficients, factorials and relatives (`Nat` namespace)

| Math | Lean |
|---|---|
| `n!` | `Nat.factorial n` / `n.factorial` / `n !` (with `open Nat`) |
| `C(n,k)` | `Nat.choose n k` / `n.choose k` (zero when `k > n`) |
| `n·(n-1)···(n-k+1)` | `Nat.descFactorial n k` |
| rising factorial | `Nat.ascFactorial n k` |
| `C(2n,n)` | `Nat.centralBinom n` |
| multinomial | `Nat.multinomial s f` (finset version) |
| multiset coefficient ("stars and bars") | `Sym α k` = multisets of size k in α, `Nat.multichoose`; count `Fintype.card (Sym α k)` (`Sym.card_sym_eq_choose`) |
| Catalan number | `catalan n` (`Mathlib.Combinatorics.Enumerative.Catalan`) |
| number of derangements | `numDerangements n`; type `derangements α` |
| Fibonacci | `Nat.fib n` |
| partitions of n (as multisets of positive parts) | `Nat.Partition n` (structure with `parts : Multiset ℕ`) |
| compositions of n (ordered) | `Composition n`; `Fintype.card (Composition n) = 2 ^ (n - 1)` |
| number of set partitions with given block sizes | `Multiset.bell m` |
| Dyck words | `DyckWord` (`semilength`), `DyckWord.card_dyckWord_semilength_eq_catalan` |
| totient | `Nat.totient n` (`φ n` with `open Nat`) |
| Stirling numbers of the second kind | **not defined** in this tree; state via `Fintype.card {f : X → Y // Function.Surjective f}` or via `Finpartition` |

### 2.8 Digits, divisibility, parity, residues

| Math | Lean |
|---|---|
| decimal digits of `n` (least significant first) | `Nat.digits 10 n : List ℕ` (e.g. `Nat.digits 10 123 = [3, 2, 1]`; `Nat.digits 10 0 = []`) |
| digits in base `b` | `Nat.digits b n` |
| number from digit list (least significant first) | `Nat.ofDigits 10 l` ; `Nat.ofDigits_digits` |
| number of digits | `(Nat.digits 10 n).length` (= `Nat.log 10 n + 1` for `n ≠ 0`, `Nat.digits_len`) |
| digit sum | `(Nat.digits 10 n).sum` |
| "n has a 6-digit decimal expansion" | `(Nat.digits 10 n).length = 6` or `n ∈ Finset.Icc 100000 999999` |
| "all digits of n lie in D" | `∀ d ∈ Nat.digits 10 n, d ∈ D` |
| "digits pairwise distinct" | `(Nat.digits 10 n).Nodup` |
| "number of odd digits of n" | `((Nat.digits 10 n).filter (fun d => d % 2 = 1)).length` or `List.countP` (Prop→Bool `decide` is inserted automatically), or `#{i : Fin (Nat.digits 10 n).length \| Odd ((Nat.digits 10 n).get i)}` |
| `a ∣ b` | `a ∣ b` (typed `\|`, the divides symbol, **not** the ASCII bar) |
| `a ≡ b (mod n)` over ℕ / ℤ | `a ≡ b [MOD n]` / `a ≡ b [ZMOD n]` |
| `n \| sum` in ℤ with ℕ-valued sum | `(n : ℤ) ∣ ∑ ...` ; `n ∣ ∑ ...` when everything is ℕ |
| remainder | `a % n` (ℕ and ℤ), `a / n` (floor division) |
| equality of residues via cast | `((a : ℤ) : ZMod n) = (b : ZMod n)`, lemma `ZMod.intCast_eq_intCast_iff` |
| even / odd | `Even n` (`∃ r, n = r + r`), `Odd n` (`∃ m, n = 2 * m + 1`); both decidable on ℕ, ℤ. `n % 2 = 0`, `n % 2 = 1` are equally acceptable |
| prime | `Nat.Prime p`, `p.Prime`; `Prime p` is the general ring notion |
| divisors | `Nat.divisors n : Finset ℕ` (needs `n ≠ 0` for sensible meaning), `Nat.properDivisors`, `(Nat.divisors n).card` |
| gcd / lcm / coprime | `Nat.gcd a b`, `Nat.lcm a b`, `Nat.Coprime a b`, `Int.gcd`, `Finset.gcd` |
| square | `IsSquare n`, or `∃ k, n = k ^ 2`; `Nat.sqrt` |
| perfect squares in a range | `{m ∈ Finset.range 100 \| IsSquare m}` or `(Finset.range 10).image (fun k => k ^ 2)` |
| residue classes | `ZMod n`; `(x : ZMod 12)`; `ZMod.val`; a statement "a^2+b^2+c^2 ≡ d^2+e^2+f^2 mod 12" can be `(a^2 + b^2 + c^2 : ZMod 12) = d^2 + e^2 + f^2` (with a b c d e f as ℤ or ℕ variables cast), or `[ZMOD 12]` |

Sum of a *subset* divisible by `m`: `m ∣ ∑ x ∈ S, x` (ℕ) or `(m : ℤ) ∣ ∑ x ∈ S, x` (ℤ). Erdős–Ginzburg–Ziv is in the library:
`Int.erdos_ginzburg_ziv (a : ι → ℤ) (hs : 2 * n - 1 ≤ #s) : ∃ t ⊆ s, #t = n ∧ ↑n ∣ ∑ i ∈ t, a i` and
`ZMod.erdos_ginzburg_ziv`.

### 2.9 Functions, bijections, permutations, iteration

| Math | Lean |
|---|---|
| injective / surjective / bijective | `Function.Injective f`, `Function.Surjective f`, `Function.Bijective f` |
| function type | `X → Y`, `Fin n → Fin m`, `ℕ → ℕ` |
| embedding / bijection / permutation | `X ↪ Y` (`Function.Embedding`), `X ≃ Y` (`Equiv`), `Equiv.Perm X` (`X ≃ X`) |
| fixed point | `f x = x`; `Function.IsFixedPt f x`; `Function.fixedPoints f` |
| derangement | `σ ∈ derangements α` i.e. `∀ x, σ x ≠ x`; `Fintype.card (derangements α) = numDerangements (card α)` (`card_derangements_eq_numDerangements`) |
| compose / iterate | `f ∘ g`; `f^[k] n` or `Nat.iterate f k n` (iterates **applied from the inside**: `f^[k+1] n = f^[k] (f n)`; also `Function.iterate_succ_apply'` states the other order) |
| change one value | `Function.update f i v` (value of `f` at `i` replaced by `v`, needs `DecidableEq`) |
| piecewise function | `if n % 2 = 0 then n / 2 else n + 1`, or pattern matching `def T : ℕ → ℕ \| 0 => 0 \| (n+1) => ...`; also `Nat.rec`, `match` |
| defining by parity of the argument | `fun n => if Even n then n / 2 else (n + 1) / 2 + 1` (use `n % 2 = 0` if you want pure computability) |
| sequences | `ℕ → ℝ`, `Fin n → ℝ`, `List ℕ`, `Finset`-indexed `ι → ℝ`, `StrictMono a`, `Monotone a`, `Antitone a` |
| function on a circle | `ZMod n → α` or `Fin n → α`; neighbour of `i` is `i + 1` and `i - 1` in `ZMod n` |
| indicator on a finite type | `Finset.univ.filter`, `Set.indicator` |
| preimage level sets | `{n : ℕ \| f^[k] n = 1}`, `Set.ncard` of it; `{n ∈ Finset.range N \| ...}` |
| rotation of `Fin n` | `finRotate n : Equiv.Perm (Fin n)` (i ↦ i+1 cyclically), `Fin.cycleRange` |

### 2.10 Extremal / "find the maximum or minimum" statements

| Wording | Lean pattern |
|---|---|
| "the least k such that P k" | `IsLeast {k : ℕ \| P k} ans` ; or `sInf {k : ℕ \| P k} = ans` ; or `Nat.find h` |
| "the greatest m such that P m" | `IsGreatest {m : ℕ \| P m} ans` ; `sSup {m : ℕ \| P m} = ans` (for ℕ; `sSup ∅ = 0`, unbounded gives `0`!) |
| "smallest possible size of a set S with property Q" | `IsLeast {k : ℕ \| ∃ S : Finset ℕ, Q S ∧ #S = k} ans` |
| "maximum / minimum of f over finite set s" | `s.sup' h f`, `s.inf' h f`, `s.max' h`, `s.min' h`; or `IsGreatest (f '' s) ans` |
| "max and min possible number of coins" (both) | `IsGreatest S maxAns ∧ IsLeast S minAns` where `S` is the set of all attainable values |
| "the answer is a constant to be found" | fix a placeholder `abbrev answer : ℕ := sorry` and state `... = answer` (or the `IsLeast/IsGreatest` pattern with `answer`) |
| "number of possible values of X" | `Set.ncard {v \| ∃ config, Valid config ∧ X config = v}` |
| bounds | `upperBounds s`, `lowerBounds s`, `BddAbove s`, `BddBelow s` |
| well-founded minimum | `WellFounded.min`, `Nat.find`, `Nat.sInf_mem` |
| `Finset` of attainable values | `(Finset.univ.filter Valid).image X` |

`IsLeast s a : Prop := a ∈ s ∧ a ∈ lowerBounds s`; `IsGreatest s a := a ∈ s ∧ a ∈ upperBounds s`.

### 2.11 Circles, polygons, cyclic arrangements

A circle of `n` equally spaced objects is best encoded by **indices in `ZMod n`** (cyclic arithmetic is built in) or `Fin n`
(also cyclic under `+`, but numerals and subtraction behave oddly for variable `n`).

| Notion | Lean |
|---|---|
| `n` objects on a circle | the type `ZMod n` (needs `[NeZero n]` for `Fintype`) or `Fin n`; for a concrete `n` just `ZMod 12`, `Fin 12` |
| the next / previous object | `i + 1`, `i - 1` in `ZMod n` |
| two objects adjacent | `j = i + 1 ∨ i = j + 1` in `ZMod n`; or `(SimpleGraph.cycleGraph n).Adj i j` (on `Fin n`) |
| objects at circular distance `d` | `j = i + d ∨ i = j + d`  (`d : ZMod n` literal) |
| diametrically opposite (n even, `n = 2m`) | `j = i + (m : ZMod n)`; for `Fin (2*m)`: `j = i + ⟨m, _⟩` is awkward, use `ZMod` |
| subset of objects of size k | `S : Finset (ZMod n)` with `#S = k`; family: `(univ : Finset (ZMod n)).powersetCard k` |
| rotation symmetry | `fun i => i + 1` is an `Equiv`: `Equiv.addRight (1 : ZMod n)`; `finRotate n` for `Fin n` |
| regular n-gon (combinatorial only) | vertices `ZMod n`, edges via cyclic adjacency; no geometry needed |
| cycle graph / path graph | `SimpleGraph.cycleGraph n : SimpleGraph (Fin n)`, `SimpleGraph.pathGraph n : SimpleGraph (Fin n)`, `SimpleGraph.circulantGraph (s : Set G)` |
| neighbours of vertex | `G.Adj v w`, `G.neighborFinset v`, `G.degree v` |
| state of a circle (apples, coins, lights) | `s : ZMod n → ℕ` (or `Bool`, `ℤ`); the *neighbours* of `i` carry `s (i - 1)` and `s (i + 1)` |

`cycleGraph n` over `Fin n`: `cycleGraph (n+1)` is `circulantGraph {1}` so `Adj i j ↔ j - i = 1 ∨ i - j = 1` (mod `n+1`);
`cycleGraph 0 = ⊥`. `SimpleGraph.pathGraph n` has `Adj u v ↔ u.val + 1 = v.val ∨ v.val + 1 = u.val`.

### 2.12 Arrays, grids, matrices, rows and columns

| Concept | Lean |
|---|---|
| `m × n` array of naturals | `Fin m → Fin n → ℕ`, or `Matrix (Fin m) (Fin n) ℕ` (`Matrix α β γ := α → β → γ`) |
| the entry in row `i` column `j` | `a i j` |
| rows increasing (left to right) | `∀ i, StrictMono (a i)` (or `Monotone`) |
| columns increasing (top to bottom) | `∀ j, StrictMono (fun i => a i j)` |
| all entries distinct / a permutation of `1..mn` | `Function.Injective (Function.uncurry a)` together with `Set.range (Function.uncurry a) = Set.Icc 1 (m*n)` |
| diagonal entries | `a i i` for `i : Fin n` (`square n × n`) |
| transpose | `a.transpose` / `aᵀ` (for `Matrix`), `fun j i => a i j` |
| row / column sums | `∑ j, a i j`, `∑ i, a i j` |
| `0/1` matrices | `Matrix (Fin m) (Fin n) (Fin 2)` / `Bool` / `ZMod 2` |
| grid points | `Fin m × Fin n`, `ℤ × ℤ`, neighbours by `|dx|+|dy| = 1` |
| Young diagrams, SSYT | `YoungDiagram`, `SemistandardYoungTableau` |
| colourings | `c : X → Fin k`; proper colouring of a graph `G.Coloring (Fin k)`, `G.Colorable k`, `G.chromaticNumber` |

### 2.13 Processes, moves, termination

Model a process as a **state type** `σ` (e.g. `Fin n → ℕ`, `ZMod n → ℤ`, pairs `(board, counter)`) and a **step relation**
`Move : σ → σ → Prop`. Then:

| Statement | Lean |
|---|---|
| "t is reachable from s" | `Relation.ReflTransGen Move s t` (zero or more steps); `Relation.TransGen Move s t` (one or more) |
| "process stops after finitely many steps" (no infinite run) | `¬ ∃ seq : ℕ → σ, ∀ k, Move (seq k) (seq (k + 1))`  or  `WellFounded (flip Move)` |
| "a final state (no move possible)" | `∀ t, ¬ Move s t` |
| "reachable terminal state with value v" | `∃ t, Relation.ReflTransGen Move s t ∧ (∀ u, ¬ Move t u) ∧ value t = v` |
| the number of steps in a run | `∃ seq : ℕ → σ, seq 0 = s ∧ (∀ k < N, Move (seq k) (seq (k+1)))` (explicit finite run of length `N`), or `Move^[k]` for a *function* step |
| deterministic iteration | `step^[k] s`; "eventually" `∃ k, step^[k] s = target` |
| "for any run" | `∀ seq : ℕ → σ, (∀ k, Move (seq k) (seq (k+1))) → False` |
| quantity that must decrease | exhibit `m : σ → ℕ` and `∀ s t, Move s t → m t < m s` (this is a *proof*, but can also be part of the statement) |
| invariants | `∀ s t, Move s t → Inv s → Inv t` |

Updating a single cell: `Function.update s i v`; updating two: nest `Function.update (Function.update s i a) j b`.

### 2.14 Set families, extremal and enumerative results in Mathlib

Useful both as *vocabulary* (definitions you can use in a statement) and as a menu of what exists.

* **Pigeonhole** (`Mathlib.Combinatorics.Pigeonhole`, `Mathlib.Data.Fintype.Pigeonhole`):
  `Finset.exists_ne_map_eq_of_card_lt_of_maps_to`, `Fintype.exists_ne_map_eq_of_card_lt`,
  `Finset.exists_lt_card_fiber_of_mul_lt_card_of_maps_to`, `Finset.exists_lt_card_fiber_of_nsmul_lt_card_of_maps_to`,
  `Finite.exists_infinite_fiber`.
* **Hall's marriage theorem**: `Finset.all_card_le_biUnion_card_iff_exists_injective (t : ι → Finset α) :
  (∀ s : Finset ι, #s ≤ #(s.biUnion t)) ↔ ∃ f : ι → α, Function.Injective f ∧ ∀ x, f x ∈ t x`.
* **Set families** (`Finset (Finset α)`, written `𝒜`):
  `Finset.shadow 𝒜`, `Finset.upShadow 𝒜`, `Finset.slice 𝒜 r` (members of size `r`), `Set.Intersecting s` (pairwise non-disjoint family;
  `Set.Intersecting.card_le : 2 * #s ≤ Fintype.card α`), `IsAntichain (· ⊆ ·) (𝒜 : Set (Finset α))`,
  `IsAntichain.sperner : #𝒜 ≤ (Fintype.card α).choose (Fintype.card α / 2)` (Sperner), local LYM inequalities (`Finset.local_lubell_yamamoto_meshalkin_inequality_div`), `Set.Sized r 𝒜` (all members have size `r`),
  Kruskal–Katona (`kruskal_katona`), Kleitman, Harris–Kleitman, Ahlswede–Zhang, Four Functions theorem,
  `Finset.Shatters`, `Finset.shatterer` (VC dimension), `Finset.Colex` (colex order), UV and down-compressions.
* **Graph theory** (`SimpleGraph V`): `G.Adj`, `G.edgeSet`, `G.edgeFinset`, `G.degree v`, `G.neighborFinset v`, `G.IsClique s`,
  `G.IsNClique n s`, `G.CliqueFree n`, `G.Colorable n`, `G.chromaticNumber`, `completeGraph V` (`⊤`), `⊥`, `cycleGraph n`, `pathGraph n`,
  `turanGraph n r`, `G.IsTuranMaximal r`, `G.Connected`, `G.Walk u v`, `p.IsPath`, `p.IsCycle` (for `p : G.Walk u v`), `G.IsHamiltonian`, `Subgraph.IsPerfectMatching`,
  `SimpleGraph.sum_degrees_eq_twice_card_edges : ∑ v, G.degree v = 2 * #G.edgeFinset`. Build a graph from a relation with
  `SimpleGraph.fromRel r` or `SimpleGraph.fromEdgeSet`, or by giving `Adj` and proofs of symmetry / irreflexivity.
  Triangle-free, Roth, Szemerédi regularity pieces exist (`Triangle.*`, `Regularity.*`).
* **Additive combinatorics**: `ThreeAPFree s`, `Finset.mulEnergy` / `Finset.addEnergy`, Cauchy–Davenport (`ZMod.cauchy_davenport`, `cauchy_davenport_of_isTorsionFree`), Erdős–Ginzburg–Ziv, Behrend construction, Freiman homomorphisms, Plünnecke–Ruzsa.
* **Ramsey-type**: `Combinatorics.Line` and `Combinatorics.Line.exists_mono_in_high_dimension` (Hales–Jewett), `Combinatorics.exists_mono_homothetic_copy`,
  Hindman's theorem (`Hindman.FP`/`Hindman.FS` for finite products/sums, `Hindman.exists_FP_of_finite_cover`). There is no graph Ramsey `R(m,n)` definition in this tree.
* **Enumerative**: derangements, Catalan, Dyck words, partitions, compositions, Bell numbers, double counting, inclusion–exclusion,
  `Nat.Partition n`, `Finset.Nat.antidiagonal`, `YoungDiagram`.
* **Geometry-free configurations**: `Configuration.ProjectivePlane`, `Configuration.HasPoints`, `Configuration.HasLines`.
* **Partitions of a set**: `Finpartition s` (`.parts : Finset (Finset α)`), `Setoid`, `Equivalence`, `Setoid.classes`.
* **Order combinatorics**: `Finset.Colex`, `IsChain`, `IsAntichain`, Dilworth is not present; `Order.Cover` (`a ⋖ b`).

### 2.15 Cardinals, ordinals and "set theory proper"

| Concept | Lean |
|---|---|
| cardinality of a type | `Cardinal.mk α` / `#α` (`open Cardinal`) |
| `ℵ₀`, continuum | `Cardinal.aleph0` / `ℵ₀`, `Cardinal.continuum` / `𝔠` (`open Cardinal`) |
| `#ℕ = ℵ₀`, `#ℤ = ℵ₀` | `Cardinal.mk_nat`, `Cardinal.mk_int` |
| `#(Set α) = 2 ^ #α` | `Cardinal.mk_set` |
| `#(Finset α) = 2 ^ card α` for finite | `Cardinal.mk_finset_of_fintype` |
| Cantor's theorem | `Cardinal.cantor`, `Function.cantor_surjective`, `Function.cantor_injective` |
| `#α ≤ #β` | `Cardinal.mk_le_of_injective`, `Cardinal.le_def`, `Nonempty (α ↪ β)` |
| `#α = #β` | `Cardinal.mk_congr (e : α ≃ β)`, `Cardinal.eq : #α = #β ↔ Nonempty (α ≃ β)` |
| countable | `Countable α`, `Set.Countable A`, `Cardinal.mk_le_aleph0_iff` |
| order types / well-orders | `Ordinal`, `Ordinal.type r`, `Ordinal.omega0` (`ω`) , `WellOrder` |
| ZFC model | `ZFSet` (`Mathlib.SetTheory.ZFC.Basic`) |
| combinatorial games | `PGame`, `SetTheory.PGame`, `Nimber` |
| Zorn / well-ordering | `zorn_le`, `zorn_subset`, `WellOrderingRel` |

### 2.16 Quantifier patterns from the problem texts

| English | Lean |
|---|---|
| "for every n ≥ 3" | `∀ n : ℕ, 3 ≤ n → ...` or `(n : ℕ) (hn : 3 ≤ n)` |
| "for all k ≥ 1" | `∀ k ≥ 1, ...` (binder form for `1 ≤ k`) |
| "there exists k such that" | `∃ k : ℕ, ...` |
| "a ≠ b", "distinct" | `a ≠ b`; pairwise distinctness of a family `f`: `Function.Injective f` or `Pairwise (fun i j => f i ≠ f j)` |
| "A, B, C subsets of {1..n}" | `A B C : Finset ℕ` with `A ⊆ Finset.Icc 1 n` etc, or elements of `(Finset.Icc 1 n).powerset` |
| "the number of triples (A,B,C) such that ..." | `#{t ∈ P ×ˢ P ×ˢ P \| cond t.1 t.2.1 t.2.2}` with `P := (Finset.Icc 1 n).powerset`, or `Fintype.card {t : Finset (Fin n) × Finset (Fin n) × Finset (Fin n) // ...}` |
| "ordered / unordered" | ordered: product `×ˢ` or tuple; unordered: `powersetCard 2`, `Sym2`, or quotient condition |
| "S has exactly k odd elements" | `#{x ∈ S \| Odd x} = k` |
| "sum of elements of S divisible by 3" | `3 ∣ ∑ x ∈ S, x` |
| "non-empty subset" | `S.Nonempty` or `S ≠ ∅` |
| "no two chosen are adjacent" | `∀ x ∈ S, ∀ y ∈ S, x ≠ y → ¬ Adj x y` (or `(S : Set V).Pairwise (fun x y => ¬ G.Adj x y)`) |
| "A ∩ B ∩ C = ∅" | `A ∩ B ∩ C = ∅` (intersection is left-associative) |
| "A ∩ B = {5, 7, 8}" | `A ∩ B = {5, 7, 8}` (the literal is a `Finset ℕ` because `A B : Finset ℕ`) |
| "write n = p + q where p, q have digits in S" | `∃ p q : ℕ, n = p + q ∧ (∀ d ∈ Nat.digits 10 p, d ∈ S) ∧ (∀ d ∈ Nat.digits 10 q, d ∈ S)` |
| "choose 6 of the 11 numbers" | `∃ T ⊆ S, #T = 6 ∧ ...` for `S : Finset ℕ` with `#S = 11` |

---

## 3. Minimal Usage Example

All examples below are complete files. Each starts with `import Mathlib` (only the first is repeated in full detail here;
each block is independently compilable). All theorem statements use `sorry` for the proof, which is intentional.
They are my own illustrative statements, not taken from any benchmark.

### 3.1 Subsets of an interval, cardinalities, `open Finset`

```lean
import Mathlib

open Finset

/-- The number of 3-element subsets of `{1, ..., 8}` is `56`.
`Icc 1 8` is the finset `{1,...,8}`, `powersetCard 3` takes the 3-element subsets,
and `#` is `Finset.card` (available because of `open Finset`). -/
theorem three_subsets_of_eight : #(powersetCard 3 (Icc 1 8 : Finset ℕ)) = 56 := by
  sorry

/-- For general `n`: the total size of all subsets of `{1, ..., n}` is `n * 2^(n-1)`.
`powerset s` is the finset of all subsets of `s`; the sum runs over those subsets `A`
and adds up their sizes `#A`. The result lives in `ℕ`. -/
theorem sum_of_subset_sizes (n : ℕ) :
    ∑ A ∈ powerset (Icc 1 n), #A = n * 2 ^ (n - 1) := by
  sorry
```

### 3.2 Filtering, `Set.ncard`, residues

```lean
import Mathlib

open Finset

/-- A filtered finset: how many `n` in `{0,...,99}` are `3 mod 7`?
`{n ∈ range 100 | n % 7 = 3}` is `Finset.filter (fun n => n % 7 = 3) (range 100)`. -/
theorem count_three_mod_seven : #{n ∈ range 100 | n % 7 = 3} = 14 := by
  sorry

/-- The same count with an (a priori infinite-type) `Set`.  `Set.ncard` returns `ℕ`
and equals the true size when the set is finite. -/
theorem ncard_three_mod_seven : Set.ncard {n : ℕ | n < 100 ∧ n % 7 = 3} = 14 := by
  sorry

/-- A congruence statement with the `[ZMOD m]` notation, with a pigeonhole flavour:
any 6 distinct integers contain two whose difference is divisible by 5.
`S : Finset ℤ` with `#S = 6`; `a ≡ b [ZMOD 5]` is `Int.ModEq 5 a b`. -/
theorem two_congruent_mod_five (S : Finset ℤ) (hS : #S = 6) :
    ∃ a ∈ S, ∃ b ∈ S, a ≠ b ∧ a ≡ b [ZMOD 5] := by
  sorry
```

(`14` is the exact count: `n = 3, 10, ..., 94`.)

### 3.3 Counting pairs of subsets, functions, injections, permutations, derangements

```lean
import Mathlib

open Finset

/-- Ordered pairs `(A, B)` of disjoint subsets of `Fin 4`.  `Finset (Fin 4)` is a
finite type, so `Fintype.card` of a subtype is allowed; the predicate `Disjoint` is decidable. -/
theorem disjoint_pairs :
    Fintype.card {p : Finset (Fin 4) × Finset (Fin 4) // Disjoint p.1 p.2} = 81 := by
  sorry

/-- Surjective functions from a 5-element type onto a 3-element type. -/
theorem surjections_five_to_three :
    Fintype.card {f : Fin 5 → Fin 3 // Function.Surjective f} = 150 := by
  sorry

/-- Injective functions as embeddings `Fin 3 ↪ Fin 7`: there are `7 * 6 * 5 = 210`. -/
theorem injections_three_to_seven : Fintype.card (Fin 3 ↪ Fin 7) = 210 := by
  sorry

/-- Permutations of `Fin 5`. -/
theorem perms_of_five : Fintype.card (Equiv.Perm (Fin 5)) = 120 := by
  sorry

/-- Derangements of `Fin 4` (permutations with no fixed point), written as a filter over
all permutations.  `univ : Finset (Equiv.Perm (Fin 4))` needs the explicit type ascription. -/
theorem derangements_of_four :
    #{σ ∈ (univ : Finset (Equiv.Perm (Fin 4))) | ∀ i, σ i ≠ i} = 9 := by
  sorry

/-- 2-element subsets (unordered pairs of distinct elements) of `{0,...,5}`, two ways:
as `powersetCard 2`, and as non-diagonal elements of `Sym2`.  `s(a, b)` would be the pair `{a, b}`. -/
theorem unordered_pairs_two_ways :
    #(powersetCard 2 (range 6)) = 15 ∧ #{z ∈ (range 6).sym2 | ¬ z.IsDiag} = 15 := by
  sorry
```

### 3.4 Digits and numbers with prescribed digit properties

```lean
import Mathlib

open Finset

/-- 4-digit numbers with pairwise distinct decimal digits.
`Nat.digits 10 n : List ℕ` lists the digits (least significant first); `List.Nodup` says
no repetition.  The interval `Icc 1000 9999` is the set of 4-digit numbers. -/
theorem four_digit_distinct :
    #{n ∈ (Icc 1000 9999 : Finset ℕ) | (Nat.digits 10 n).Nodup} = 4536 := by
  sorry

/-- 3-digit numbers whose digit sum is 10. -/
theorem three_digit_sum_ten :
    #{n ∈ (Icc 100 999 : Finset ℕ) | (Nat.digits 10 n).sum = 10} = 54 := by
  sorry

/-- Numbers below 1000 all of whose digits belong to a given finset of digits.  Note: `Nat.digits 10 0 = []`,
so `0` satisfies the condition vacuously and is counted. -/
theorem digits_from_odd_set :
    #{n ∈ range 1000 | ∀ d ∈ Nat.digits 10 n, d ∈ ({1, 3, 5} : Finset ℕ)} = 40 := by
  sorry

/-- Number of odd digits, using `List.filter` (the Prop `d % 2 = 1` is turned into a `Bool` by `decide`
automatically).  Statement: some 5-digit number has exactly two odd digits and digit sum 12. -/
theorem some_five_digit_number :
    ∃ n ∈ (Icc 10000 99999 : Finset ℕ),
      ((Nat.digits 10 n).filter (fun d => d % 2 = 1)).length = 2 ∧ (Nat.digits 10 n).sum = 12 := by
  sorry
```

### 3.5 Extremal statements with `IsLeast` / `IsGreatest`

```lean
import Mathlib

open Finset

/-- Least `k` such that every `k`-element subset of `{1,...,20}` contains two distinct
elements, one dividing the other.  `IsLeast s a` means `a ∈ s ∧ a` is a lower bound of `s`.
`11` is the answer; the quantifier `∀ S : Finset ℕ` ranges over all finite sets of naturals. -/
theorem least_divisible_pair :
    IsLeast {k : ℕ | ∀ S : Finset ℕ, S ⊆ Icc 1 20 → #S = k →
      ∃ a ∈ S, ∃ b ∈ S, a ≠ b ∧ a ∣ b} 11 := by
  sorry

/-- Largest subset of `{1,...,20}` with no element dividing another one: `IsGreatest`.
Both the extremal size and an attaining witness are part of the statement. -/
theorem greatest_antichain_size :
    IsGreatest {m : ℕ | ∃ S : Finset ℕ, S ⊆ Icc 1 20 ∧ #S = m ∧
      ∀ a ∈ S, ∀ b ∈ S, a ≠ b → ¬ a ∣ b} 10 := by
  sorry

/-- A placeholder-answer pattern: when the problem says "find the least ..." but you do not want to
commit to the value, introduce a constant for the unknown answer and let the statement mention it.
Here: the least size of a subset of `{1,...,10}` that contains two elements summing to `11`
(every statement of this shape is well-typed whatever the placeholder is). -/
abbrev sum_eleven_answer : ℕ := sorry

theorem sum_eleven_least :
    IsLeast {k : ℕ | ∀ S : Finset ℕ, S ⊆ Icc 1 10 → #S = k →
      ∃ a ∈ S, ∃ b ∈ S, a ≠ b ∧ a + b = 11} sum_eleven_answer := by
  sorry
```

(`IsLeast` over a set that contains `0` or accepts degenerate `S` is trivial; always double-check that the set is
non-degenerate. Here `k = 0` is excluded because `S = ∅` has no pair; the true answer is `6`.)

### 3.6 Circular arrangements with `ZMod n` and `cycleGraph`

```lean
import Mathlib

open Finset

/-- Positions on a circle of 12 equally spaced points are `ZMod 12`; `i + 1` is the next point
clockwise (cyclically).  Statement: the number of ordered pairs of points at circular
distance exactly 3 is 24. -/
theorem pairs_at_distance_three :
    #{p ∈ (univ : Finset (ZMod 12 × ZMod 12)) | p.2 = p.1 + 3 ∨ p.1 = p.2 + 3} = 24 := by
  sorry

/-- Subsets are `Finset (ZMod 12)`.  The 2-element subsets containing two diametrically opposite points
(points differing by `6`): there are 6 of them. -/
theorem opposite_pairs :
    #{S ∈ powersetCard 2 (univ : Finset (ZMod 12)) | ∃ x ∈ S, ∃ y ∈ S, y = x + 6} = 6 := by
  sorry

/-- Using the library's cycle graph on `Fin 5`: number of proper 3-colourings of the 5-cycle is 30.
A colouring is a function `c : Fin 5 → Fin 3` with `c i ≠ c j` whenever `i, j` are adjacent. -/
theorem five_cycle_three_colourings :
    Fintype.card {c : Fin 5 → Fin 3 // ∀ i j, (SimpleGraph.cycleGraph 5).Adj i j → c i ≠ c j} = 30 := by
  sorry

/-- A parametric statement over `ZMod n`: on a circle with at least 3 points the two neighbours of a point differ. -/
theorem circle_neighbours_differ (n : ℕ) (hn : 3 ≤ n) (i : ZMod n) : i + 1 ≠ i - 1 := by
  sorry

/-- Counting over a circle of variable size needs `Fintype (ZMod n)`, which requires `[NeZero n]`
in the signature. -/
theorem circle_pairs (n : ℕ) [NeZero n] :
    #{p ∈ (univ : Finset (ZMod n × ZMod n)) | p.2 = p.1 + 1} = n := by
  sorry
```

(`ZMod 12`, `Fin 12` are fine for concrete sizes. For a variable `n` the instance `Fintype (ZMod n)` requires `[NeZero n]`.)

### 3.7 Grids / arrays

```lean
import Mathlib

open Finset

/-- A rectangular array with strictly increasing rows and columns.  For arrays of shape
`(m+1) × (n+1)`, the top-left entry is smaller than the bottom-right entry.
`Fin (m+1) → Fin (n+1) → ℕ` is the type of arrays; `a i j` is row `i`, column `j`.
`Fin.last m` is the last index of `Fin (m+1)`; `StrictMono` expresses "strictly increasing". -/
theorem corner_entries (m n : ℕ) (a : Fin (m + 1) → Fin (n + 1) → ℕ)
    (hrow : ∀ i, StrictMono (a i)) (hcol : ∀ j, StrictMono (fun i => a i j)) :
    a 0 0 ≤ a (Fin.last m) (Fin.last n) := by
  sorry

/-- Counting `3 × 3` boolean arrays with exactly one `true` per row. -/
theorem one_true_per_row :
    Fintype.card {M : Fin 3 → Fin 3 → Bool //
      ∀ i, #(univ.filter (fun j => M i j = true)) = 1} = 27 := by
  sorry

/-- The set of values that can appear at position `(0,0)` of some array with distinct entries from
`{1,...,6}` forming a `2 × 3` array with increasing rows.  `Set.ncard` counts that set. -/
theorem values_at_origin :
    Set.ncard {v : ℕ | ∃ a : Fin 2 → Fin 3 → ℕ, (∀ i, StrictMono (a i)) ∧
      Function.Injective (Function.uncurry a) ∧
      Set.range (Function.uncurry a) = Set.Icc 1 6 ∧ a 0 0 = v} = 4 := by
  sorry
```

(`a 0 0` is the smallest element of the first row, so it can be any of `1, 2, 3, 4`.)

### 3.8 Iterating a function: `f^[k]`, recursion definitions, level sets

```lean
import Mathlib

open Finset

/-- A function defined by cases on parity.  `if ... then ... else ...` needs a decidable condition,
which `n % 2 = 0` is. -/
def halfOrNext (n : ℕ) : ℕ := if n % 2 = 0 then n / 2 else n + 3

/-- The digit-sum map, defined from `Nat.digits`. -/
def digitSum (n : ℕ) : ℕ := (Nat.digits 10 n).sum

/-- Repeated application: `digitSum^[k] n` applies `digitSum` to `n` exactly `k` times.
Statement: iterating the digit sum eventually lands in `{0, ..., 9}`. -/
theorem digit_sum_eventually_small (n : ℕ) : ∃ k : ℕ, digitSum^[k] n < 10 := by
  sorry

/-- A level set of iterates, counted with `Set.ncard`: the number of `n` with `halfOrNext^[2] n = 0`
(just illustrates `Set.ncard` of a level set with an iterate). -/
theorem level_set_count : Set.ncard {n : ℕ | halfOrNext^[2] n = 0} = 1 := by
  sorry

/-- Level-set counts for iterates: `levelCount f k` is the number of `n` with `f^[k] n = 1`
(`Set.ncard`, so the definition needs no finiteness proof).  A statement relating consecutive counts
is then an equation between values of `levelCount`; here it is stated for an arbitrary `T` purely to show the syntax
(for a concrete problem, `T` would be the specific function, defined by `def` as above). -/
noncomputable def levelCount (f : ℕ → ℕ) (k : ℕ) : ℕ := Set.ncard {n : ℕ | f^[k] n = 1}

theorem count_recurrence_shape (T : ℕ → ℕ) :
    ∀ k ≥ 1, levelCount T (k + 2) = levelCount T (k + 1) + levelCount T k := by
  sorry
```

### 3.9 Processes: move relation, reachability, termination, maximal and minimal outcomes

```lean
import Mathlib

/-- Five lights in a row.  A move picks a position `i` (`i : Fin 4`, so `i.castSucc` and `i.succ` are two
consecutive positions of `Fin 5`) where the left light is on and the right light is off, and shifts the
"on" to the right.  `Function.update s p v` is `s` with the value at `p` replaced by `v`. -/
def LightMove (s t : Fin 5 → Bool) : Prop :=
  ∃ i : Fin 4, s i.castSucc = true ∧ s i.succ = false ∧
    t = Function.update (Function.update s i.castSucc false) i.succ true

/-- Reachability: from lights `0,1` on to lights `3,4` on, in finitely many (possibly zero) moves.
`Relation.ReflTransGen r a b` is the reflexive-transitive closure of `r`. -/
theorem lights_reachable :
    Relation.ReflTransGen LightMove (fun i => decide (i.val < 2)) (fun i => decide (3 ≤ i.val)) := by
  sorry

/-- "The process stops": there is no infinite sequence of legal moves. -/
theorem lights_terminate : ¬ ∃ seq : ℕ → (Fin 5 → Bool), ∀ k, LightMove (seq k) (seq (k + 1)) := by
  sorry

/-- The same statement as well-foundedness of the reversed relation. -/
theorem lights_wellFounded : WellFounded (flip LightMove) := by
  sorry

/-- A process that also keeps a score.  State = (board on a 6-cycle, bank).  A move removes two from some
position `i` of the circle `ZMod 6` and adds one to the bank. "Terminal" means no further move.
Extremal statement: among all terminal outcomes, the largest bank equals `2` when position `0` starts with
five items and the others with one. -/
def BankMove (s t : (ZMod 6 → ℕ) × ℕ) : Prop :=
  ∃ i : ZMod 6, 2 ≤ s.1 i ∧ t = (Function.update s.1 i (s.1 i - 2), s.2 + 1)

theorem max_bank :
    IsGreatest
      {b : ℕ | ∃ s : (ZMod 6 → ℕ) × ℕ,
        Relation.ReflTransGen BankMove ((fun i => if i = 0 then 5 else 1 : ZMod 6 → ℕ), 0) s ∧
        (∀ u, ¬ BankMove s u) ∧ s.2 = b}
      2 := by
  sorry
```

### 3.10 Cardinalities of infinite sets, `Cardinal`

```lean
import Mathlib

-- The scoped notations `#`, `ℵ₀` live in the `Cardinal` namespace, so we open it locally with
-- `open ... in` (this avoids a clash with `Finset`'s `#` if both are used in a file).
-- Note: a docstring must come AFTER `open ... in`, never before it.
open Cardinal in
/-- There are as many subsets of `ℕ` as there are elements of `2^ℵ₀`. -/
theorem subsets_of_nat : #(Set ℕ) = 2 ^ ℵ₀ := by
  sorry

/-- Writing the same thing without any `open`. -/
theorem subsets_of_nat' : Cardinal.mk (Set ℕ) = 2 ^ Cardinal.aleph0 := by
  sorry

/-- Finite and infinite sets: `Set.Finite`, `Set.Infinite`, `Set.encard` (values in `ℕ∞`, `⊤` means infinite). -/
theorem encard_of_evens : ({n : ℕ | Even n} : Set ℕ).encard = ⊤ := by
  sorry
```

### 3.11 General-`n` statements with real-number conclusions (casts)

```lean
import Mathlib

open Finset

/-- Mixing ℕ-valued counts with a rational bound.  The inequality is stated in `ℚ`, so each natural number
that enters it is cast explicitly: `(n : ℚ)`.  `b : ℕ → ℕ` is an arbitrary sequence bounded by the assumption. -/
theorem sum_bound (n : ℕ) (hn : 1 ≤ n) (b : ℕ → ℕ)
    (hb : ∀ j ∈ Icc 1 n, b j ≤ j ^ 2) :
    ((∑ j ∈ Icc 1 n, b j : ℕ) : ℚ) ≤ (n : ℚ) / 3 * ((n : ℚ) ^ 2 + 3 * n + 2) := by
  sorry
```

### 3.12 Set-family statements

```lean
import Mathlib

open Finset

/-- A family of subsets of `Fin 6` that is *intersecting* (any two members share an element); its size
is at most `2^5`.  The family is a `Finset (Finset (Fin 6))`; `Set.Intersecting` takes the family
coerced to a `Set`. -/
theorem intersecting_family_bound (𝒜 : Finset (Finset (Fin 6))) (h : (𝒜 : Set (Finset (Fin 6))).Intersecting) :
    #𝒜 ≤ 2 ^ 5 := by
  sorry

/-- An antichain of subsets (no one contains another), in the form used by Sperner's theorem. -/
theorem antichain_bound (𝒜 : Finset (Finset (Fin 6)))
    (h : IsAntichain (· ⊆ ·) (𝒜 : Set (Finset (Fin 6)))) : #𝒜 ≤ Nat.choose 6 3 := by
  sorry

/-- A partition of `Fin 5` into blocks (a `Finpartition`) with exactly 2 blocks: the number of such
partitions is 15.  Needs a `Fintype (Finpartition (univ : Finset (Fin 5)))` instance, which exists. -/
theorem two_block_partitions :
    Fintype.card {P : Finpartition (Finset.univ : Finset (Fin 5)) // #P.parts = 2} = 15 := by
  sorry
```

---

## 4. Common Pitfalls & Gotchas

1. **`#s` needs `open Finset`.** Otherwise it is a parse error (`#` starts a command). Use `s.card` if you cannot open the
   namespace. With `open Cardinal` as well, `#` becomes overloaded; use `Cardinal.mk` explicitly or `open Cardinal in`.
2. **`ℕ` starts at 0 and subtraction/division truncate.** "Positive integers up to n" is `Finset.Icc 1 n`, never
   `Finset.range n` (which is `{0,...,n-1}`). `n - 1` for `n = 0` is `0`. For real division cast: `(a : ℝ) / b`; a `ℕ`
   division `n / 3` is floor division, silently wrong for `n/3 * (...)`.
3. **`Finset.range n` vs `Finset.Icc 1 n` vs `Finset.Ico`.** `range n = {0..n-1}`, `Icc a b` includes both ends,
   `Ico a b` excludes `b`.
4. **Missing `Decidable` / `DecidableEq`.** `Finset.filter`, `∪`, `∩`, `image`, `powerset` filters need decidability. Fix: add
   `open Classical in` before the theorem, or work with `Set`/`Set.ncard`. Writing `{x ∈ s | p x}` where `p` is not decidable
   gives "failed to synthesize Decidable".
5. **`Set.ncard` of an infinite set is `0`; `Nat.card` too.** A statement `Set.ncard A = 0` is true for infinite `A`. If finiteness
   matters, add `A.Finite`, or use `Set.encard`/`Finset.card`. `Set.encard` takes values in `ℕ∞`: compare with `(5 : ℕ∞)`.
6. **`Fintype.card` of a subtype** needs instances `Fintype {x // p x}`; for decidable `p` on a finite type Lean finds them. If it
   cannot, use `Nat.card {x // p x}` (no instance needed) or `Set.ncard {x | p x}`.
7. **Type ascriptions for literals.** `{1, 2, 3}` alone is ambiguous between `Set ℕ`, `Finset ℕ`, `Multiset ℕ`. Write
   `({1, 2, 3} : Finset ℕ)`. In `A ∩ B = {5, 7, 8}` the type is forced by `A B : Finset ℕ`.
   In `Finset.Icc 1 n` with `n : ℕ` the type is `ℕ`; for a literal-only range write `(Finset.Icc 1 20 : Finset ℕ)` to avoid
   numerals defaulting oddly.
8. **`Finset.univ` needs a type.** Write `(univ : Finset (Fin 5))` or let the context fix it. `Finset.filter` on `univ` is
   `{x ∈ (univ : Finset X) | ...}` or `univ.filter ...`.
9. **`Fin n` for variable `n`.** Numerals `0`, `1` in `Fin n` require `[NeZero n]`; `Fin (n+1)` always has them. Subtraction in `Fin`
   wraps around. For cyclic structures prefer `ZMod n` (with `[NeZero n]` for `Fintype`), for linear indexing `Fin (n+1)`
   or `Finset.range`. Coercion `(i : ℕ)` for `i : Fin n` is `Fin.val`.
10. **`ZMod n` versus `Fin n`.** `ZMod 0 = ℤ`, and `ZMod (n+1)` is *definitionally* `Fin (n+1)`, but the ring instance on `Fin n`
    is not global: use `ZMod` when you want `+`, `-`, `*` mod `n`. Coercions: `(k : ZMod n)` for `k : ℕ` or `ℤ`.
    The map back is `ZMod.val : ZMod n → ℕ`.
11. **Precedence of `∑`.** `∑ x ∈ s, f x + 1` parses as `∑ x ∈ s, (f x + 1)`. Parenthesize: `(∑ x ∈ s, f x) + 1`.
    `∑ x ∈ s with p x, f x` filters. The old `∑ x in s, f x` form is deprecated; use `∈`.
12. **`∣` is not `|`.** Divisibility is typed `\mid` and printed `∣`; the ASCII bar `|` is used in set-builder and filter notation.
13. **Set-builder with `Finset` binder:** `{x ∈ s | p x}` is a `Finset` if `s : Finset _` and a `Set` if `s : Set _`. The form
    `{x | p x}` is always a `Set` (or a `Finset` only when expected type forces it and the type is a `Fintype`). Use a binder
    over a finset to be safe.
14. **Powerset of `Set` vs `Finset`.** `𝒫 A` / `Set.powerset A` is a `Set (Set α)`; `A.powerset` for `A : Finset α` is a
    `Finset (Finset α)`. Finite-type version: `(univ : Finset (Finset (Fin n)))`.
15. **Pairs of sets: `{A, B}` vs `(A, B)`.** `(A, B)` is an *ordered* pair (`Prod`); `{A, B}` as a set/finset collapses when
    `A = B`. "Unordered pairs `{A,B}` with `A ≠ B`" means `Finset.powersetCard 2 𝒮` for the family `𝒮 := powerset X`; or
    `Sym2 (Finset α)` with `¬ z.IsDiag`. Do not count ordered pairs and divide by 2 unless the problem does so.
16. **Intersection chains.** `A ∩ B ∩ C = ∅` is `(A ∩ B) ∩ C = ∅`. "pairwise disjoint" for a family `A : ι → Finset α` is
    `Pairwise (fun i j => Disjoint (A i) (A j))`; there are also `Set.PairwiseDisjoint (↑s : Set ι) A`.
17. **`Set.Pairwise` vs `Pairwise`.** `Pairwise r` is over the whole type; `Set.Pairwise S r` is over a subset `S`.
    For a finset `s` use `(s : Set α).Pairwise r` (coerce) or `∀ x ∈ s, ∀ y ∈ s, x ≠ y → r x y`.
18. **`Nat.digits` is little-endian**: `Nat.digits 10 123 = [3, 2, 1]`; `Nat.digits 10 0 = []`. So "n has exactly 6 digits"
    is `(Nat.digits 10 n).length = 6` (for `n = 0` the length is `0`). Leading zeros do not exist as digits.
    Digit *positions* and "the first digit" need `List.getLast` or `(Nat.digits 10 n).get ...`; reversing the list
    (`.reverse`) gives most-significant-first.
19. **`Nat.choose n k = 0` when `k > n`.** And `Nat.descFactorial`, `Nat.ascFactorial` argument order is `(n k)`.
    `n.choose k` is `C(n,k)`; there is no `C(n,k)` notation.
20. **Iterates.** `f^[k]` applies `f` `k` times; `f^[0] = id`. The notation takes `f` as an *expression*
    (`halfOrNext^[3] n`). "Tᵏ(n) = Tᵏ⁻¹(T(n))" is exactly `Nat.iterate` (it iterates inside-out), consistent with `f^[k+1] n = f^[k] (f n)`.
    For a function defined by cases, write a `def` and reuse it: statements are cleaner and avoid giant lambdas.
21. **Defining functions by cases on parity.** `if n % 2 = 0 then ... else ...` is decidable and computable. A definition
    `T (2 * k) = k`, `T (2 * k + 1) = k + ...` can be written as a hypothesis (`hT : ∀ k, T (2*k) = k ∧ T (2*k+1) = ...`) with
    `T : ℕ → ℕ` a variable; this is equivalent to giving the definition, and often easier to read.
22. **`IsLeast`/`IsGreatest` and `sInf`/`sSup`.** `sInf ∅ = 0` in `ℕ` and `sSup` of an unbounded set is `0`; always prefer
    `IsLeast S a`/`IsGreatest S a` which also asserts membership (attained) and the bound. Check that `S` is not accidentally
    containing a trivial element like `0` (for instance because of vacuous quantification).
23. **"The answer is ..."** problems ("Find the number of ...") are formalized as `statement = answer` with the answer a concrete
    value (or an `abbrev answer : ℕ := sorry` placeholder when the answer is not given). A statement with an unspecified answer cannot be false.
24. **Processes.** Do not formalize "this process stops" as `∃ n, ...` about a *particular* run; quantify over all runs: no infinite
    sequence of moves, or `WellFounded (flip Move)`. For a move that requires a condition (e.g. "has more apples than both
    neighbours combined"), put the condition **inside** the `Move` relation: `Move s t := ∃ i, s (i-1) + s (i+1) < s i ∧ t = ...`.
    Use `ZMod n` so the neighbours wrap around the circle, and note that for `n = 3` the two neighbours of `i` are distinct
    only because of `i - 1 ≠ i + 1`.
25. **`Function.update` order.** `Function.update f i v` replaces the value at `i`; in two-step updates the later one wins if the
    indices coincide (they usually do not). Neighbour updates on `ZMod n` with small `n` (e.g. `n = 2`) can coincide.
26. **Universe / `Type*` and coercions of `Finset` to `Set`.** Statements mixing `Finset` and `Set` (like
    `IsAntichain (· ⊆ ·) (𝒜 : Set (Finset α))`, `Set.Intersecting (↑𝒜)`, `Set.PairwiseDisjoint ↑s f`) need the explicit
    coercion `(𝒜 : Set _)` or `↑𝒜`. The coercion lemma names are `Finset.coe_*`, `Finset.mem_coe`.
27. **`Finset.sum` of a function into ℕ vs cast.** `∑ i ∈ s, (f i : ℚ)` (cast inside) is different syntactically from
    `((∑ i ∈ s, f i : ℕ) : ℚ)` (cast outside); they are equal (`Nat.cast_sum`) but a statement should pick one. Both type-check.
28. **Instances for graphs.** `SimpleGraph.cycleGraph n` lives on `Fin n`; `G.degree`, `G.edgeFinset` need
    `[Fintype V] [DecidableRel G.Adj]`. For custom graphs defined by `Adj`, give the `DecidableRel` instance or use
    `open Classical in`. `SimpleGraph.fromRel r` builds a symmetric irreflexive graph from any relation.
29. **`Disjoint` for finsets vs `∩ = ∅`.** They are equivalent (`Finset.disjoint_iff_inter_eq_empty`); `Disjoint` is the standard
    spelling in the library.
30. **Name changes.** Mathlib renames often. Statement-level names that are stable in this version: `Finset.card`, `Finset.powerset`,
    `Finset.powersetCard`, `Finset.Icc`, `Finset.range`, `Finset.filter`, `Finset.image`, `Fintype.card`, `Set.ncard`, `Set.encard`,
    `Nat.digits`, `Nat.choose`, `Nat.factorial`, `Function.Injective`, `Equiv.Perm`, `SimpleGraph`. The `Finset` lemma
    `Finset.card_insert_of_notMem` (note the spelling `notMem`) replaced `card_insert_of_not_mem`; `List.Chain'` is the current name for
    "consecutive elements are related" in this version.
31. **Mathlib is "unreleased".** If a name from older tutorials or training data fails, search the tree (`grep -rn "def foo" Mathlib`)
    before assuming it does not exist. In particular, `open BigOperators` is no longer necessary (the notation is global), and
    `∑ x in s` is deprecated in favour of `∑ x ∈ s`.
32. **`noncomputable`.** A `def` that uses `Set.ncard`, `Set.encard`, `Nat.card`, `sInf`/`sSup`, `Classical` choice or non-decidable `Finset.filter` must be marked `noncomputable def`, otherwise Lean reports "failed to compile definition, consider marking it as 'noncomputable'". Theorem statements are not affected.
33. **Statement vs. proof separation.** Wrap auxiliary definitions with `def` (or `abbrev`) before the theorem; give
    `sorry` as the proof. Use `theorem name : statement := by sorry`; all tactics are irrelevant for the autoformalization task.

---

## 5. Key Files Structure

```
Mathlib/
├── Data/
│   ├── Set/
│   │   ├── Basic.lean, Defs.lean, Lattice.lean, Image.lean, Finite/Basic.lean, Card.lean        (Set, ncard, encard)
│   │   ├── Pairwise/Basic.lean                                                                  (Set.Pairwise, PairwiseDisjoint)
│   │   └── Function.lean, Prod.lean, Countable.lean, Operations.lean, Notation.lean
│   ├── Finset/
│   │   ├── Defs.lean, Basic.lean, Card.lean, Filter.lean, Image.lean, Insert.lean, Range.lean   (core Finset API)
│   │   ├── Powerset.lean, Prod.lean (×ˢ, diag, offDiag), Sym.lean, Sigma.lean, Slice.lean      (powerset, powersetCard, products)
│   │   ├── Max.lean, Sort.lean, Lattice/Fold.lean, NatAntidiagonal.lean, Interval.lean
│   │   └── Union.lean (biUnion), Disjoint.lean, Image.lean, Pi.lean
│   ├── Fintype/
│   │   ├── Basic.lean, Defs.lean, Card.lean, BigOperators.lean, Powerset.lean, Perm.lean, CardEmbedding.lean
│   │   ├── Pi.lean (piFinset), Pigeonhole.lean, Fin.lean, Sum.lean, Prod.lean
│   ├── Nat/
│   │   ├── Choose/Basic.lean, Central.lean, Multinomial.lean, Sum.lean, Vandermonde.lean       (binomials)
│   │   ├── Factorial/Basic.lean (factorial, ascFactorial, descFactorial), Digits/Defs.lean, ModEq.lean
│   │   ├── Fib/Basic.lean, Totient.lean, Prime/*, Count.lean, Nth.lean, Find.lean, Lattice.lean
│   │   └── Notation.lean (ℕ)
│   ├── Int/ModEq.lean, Interval.lean, Notation.lean (ℤ)
│   ├── ZMod/Defs.lean, Basic.lean                                                              (cyclic structures)
│   ├── Sym/Sym2.lean, Card.lean, Basic.lean                                                    (unordered pairs, multisets of size k)
│   ├── Matrix/Defs.lean, Basic.lean, Notation.lean
│   ├── List/Basic.lean, Nodup.lean, Chain.lean, Sort.lean, Perm/*, Rotate.lean, Range.lean
│   ├── Multiset/*, Finsupp/*, Vector/*, Fin/Basic.lean, Fin/Tuple/*
│   └── ENat/Basic.lean (ℕ∞), PNat/*                                                            (ℕ+)
├── Algebra/
│   ├── BigOperators/Group/Finset/Defs.lean, Basic.lean, Powerset.lean, Piecewise.lean         (∑ ∏ notations and lemmas)
│   ├── BigOperators/Intervals.lean, Fin.lean, Ring/*, NatAntidiagonal.lean
│   ├── Group/Even.lean, Group/Nat/Even.lean, Ring/Parity.lean                                 (Even, Odd)
│   └── Order/Antidiag/Prod.lean                                                                (HasAntidiagonal)
├── Order/
│   ├── Interval/Finset/Defs.lean, Nat.lean, Fin.lean, Box.lean                                (Finset.Icc, Ico, Ioc, Ioo)
│   ├── Bounds/Defs.lean (IsLeast, IsGreatest, upperBounds), WellFounded.lean, Antichain.lean, Chain.lean
│   ├── Partition/Finpartition.lean, SymmDiff.lean, Disjoint.lean, Cover.lean, BooleanAlgebra/*
│   └── Basic.lean, Lattice.lean, ConditionallyCompleteLattice/*  (sSup, sInf)
├── Logic/
│   ├── Function/Iterate.lean (f^[n]), Function/Basic.lean, Equiv/Defs.lean, Equiv/Fin/Rotate.lean (finRotate)
│   ├── Embedding/Basic.lean, Relation.lean (ReflTransGen), Pairwise.lean, Basic.lean
├── GroupTheory/Perm/Basic.lean, Fin.lean, Cycle/*                                             (permutations)
├── SetTheory/
│   ├── Cardinal/Defs.lean, Basic.lean, Order.lean, Finite.lean (Nat.card), Continuum.lean, Aleph.lean, ToNat.lean
│   ├── Ordinal/*, ZFC/*, Game/*, PGame/*, Nimber/*, Descriptive/*, Lists.lean
├── NumberTheory/Divisors.lean                                                                 (Nat.divisors)
├── Combinatorics/
│   ├── Pigeonhole.lean, Configuration.lean, HalesJewett.lean, Hindman.lean, Nullstellensatz.lean, Schnirelmann.lean, Colex.lean
│   ├── Enumerative/
│   │   ├── DoubleCounting.lean, InclusionExclusion.lean, Catalan.lean, DyckWord.lean
│   │   ├── Partition.lean, Composition.lean, Bell.lean, IncidenceAlgebra.lean
│   ├── Derangements/Basic.lean, Finite.lean, Exponential.lean
│   ├── Hall/Basic.lean, Finite.lean
│   ├── SetFamily/Shadow.lean, LYM.lean, Intersecting.lean, KruskalKatona.lean, Kleitman.lean, HarrisKleitman.lean,
│   │            AhlswedeZhang.lean, FourFunctions.lean, Shatter.lean, Compression/{Down,UV}.lean
│   ├── SimpleGraph/Basic.lean, Finite.lean, Clique.lean, Coloring.lean, Circulant.lean (cycleGraph), Hasse.lean (pathGraph),
│   │               DegreeSum.lean, Turan.lean, Walk.lean, Paths.lean, Connectivity/*, Matching.lean, Hamiltonian.lean,
│   │               Bipartite.lean, Acyclic.lean, Triangle/*, Regularity/*, Subgraph.lean, Maps.lean
│   ├── Additive/ErdosGinzburgZiv.lean, CauchyDavenport.lean, AP/Three/Defs.lean, Behrend.lean, Energy.lean, FreimanHom.lean
│   ├── Young/YoungDiagram.lean, SemistandardTableau.lean
│   ├── Digraph/*, Quiver/*, Graph/Basic.lean, Extremal/RuzsaSzemeredi.lean, Optimization/ValuedCSP.lean
└── Mathlib.lean                                                                                (imports everything)
```

### Quick decision guide

* Count subsets / tuples of a *concrete small finite set* → `Finset`, `#`, `Finset.filter`, `powerset`/`powersetCard`, `Fintype.card`.
* Quantify over *all finite sets of naturals* ("for every S ⊆ {1..20}", "exists a set D of digits") → `S : Finset ℕ` plus
  `S ⊆ Finset.Icc 1 20` etc.
* Infinite sets or cardinals → `Set`, `Set.encard`, `Cardinal`.
* Circle / polygon of `n` points → `ZMod n` (or `Fin n` with `cycleGraph n`); adjacency `j = i ± 1`.
* Digits / residues → `Nat.digits 10 n`, `[MOD m]`, `[ZMOD m]`, `ZMod m`, `%`, `∣`.
* Iterated map → `f^[k]`; level-set counts via `Set.ncard`.
* Min/max/smallest/largest → `IsLeast` / `IsGreatest` on a set of ℕ.
* Process with moves → state type + `Move` relation; `ReflTransGen` for reachability; no infinite sequence or `WellFounded (flip Move)` for termination.
* Arrays → `Fin m → Fin n → ℕ`, `StrictMono` rows and columns.
