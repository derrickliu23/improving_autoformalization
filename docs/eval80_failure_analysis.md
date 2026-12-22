# Why BEq+ fails on Geometry and Set Theory (eval80, refine runs)

Hand analysis of the 20 Geometry and the 20 Set Theory & Combinatorics problems of the 80-problem set
(`configs/indimathbench_eval80.json`), comparing each reference with the final output of the three refinement runs
(Qwen3-235B, DeepSeek V3.2 thinking, GLM-5 thinking, all with `docs/context`); the Claude Sonnet 4.6 refine run was added
later and has its own section below. BEq+ (scored under `import Mathlib`; see `results/analysis_eval80/rescoring/`) succeeded on 0 of the 60 Geometry
outputs of the first three models and on 3 of their 60 Set Theory outputs (GLM `rmo_2011_2`, Qwen `rmo_2003_4`, DeepSeek
`rmo_2002_4`); for Sonnet 4.6 it succeeded on 0 of 20 and on 1
of 20 (`rmo_2002_4`).

## How to read this

Every problem gets a verdict from these categories:

- **R, reference defect**: the reference is vacuous, trivially true, false, or clearly not the problem's statement.
- **M, model error**: the model's statement is false, trivial, or not the problem's statement.
- **L, BEq+ limitation**: the model's statement looks faithful (and the reference is fine), but proving the two
  equivalent needs more than the fixed tactic battery (different encoding, a lemma, a computation, differently
  named helpers).
- **S, small difference**: the model adds or drops a hypothesis, or strengthens or weakens the conclusion. This is
  correct but not exactly equivalent.

How sure each claim is:

- **[Lean]** compiled in Lean (the proofs are in the appendix).
- **[num]** a numeric counterexample.
- **[hand]** reasoning from reading the code. "Faithful" always means "I judge it faithful by reading", not a proved
  equivalence.

Not checked anywhere: whether each model statement is *true*, and the equivalences themselves.

## Findings across both categories

1. Many references are defective. Machine-checked: 6 problems with a vacuous, trivial or false reference
   (`inmo_2008_4`, `rmo_2014.4_5`, `inmo_2000_4`, `inmo_2004_1`, `inmo_2004_6`, `inmo_2023_5`). Numeric or by inspection:
   `inmo_2013_1`, `rmo_2010_5`. Several more are looser than the problem.
2. Lean traps recur in both references and model outputs:
   - Default binders `(x : T := v)` in a theorem are free arguments, not definitions (reference `inmo_2013_1`, Qwen
     `rmo_2014.5_6`).
   - `∧` binds tighter than `∨` (`inmo_2008_4`).
   - A segment has empty `interior` in dimension 2 or more.
   - The same `s` reused in three hypotheses.
   - A numeral in `Fin 5` wraps around: `(5 : Fin 5) = 0`, so `j + 1 < 5` is always false (Qwen `inmo_2020_6`).
   - A theorem quantified over the bound `N` that should be existential (reference `inmo_2004_6`).
   - A `sorry` inside a statement or definition still compiles (Qwen `inmo_2018_3`, `inmo_2018_2`; GLM `inmo_2005_4`).
3. Set Theory failures are almost all BEq+ limits: counting statements written differently (digits by arithmetic or by
   `Nat.digits`, `Finset` or `Set.ncard`, ordered pairs or subsets), helper definitions with different names, or
   the same name with different bodies. These are equivalences only by computation or a bijection.
4. GLM-5 and Sonnet 4.6 had the fewest genuine errors in both categories. Qwen made the most. Sonnet 4.6 had one
   confirmed error in the 40 problems (`rmo_2015.2_5`) and one doubtful one (`inmo_2023_5`).
5. BEq+ runs the two directions in a fixed order and stops at the first failure, and the directions are not logged
   (see the last section).

---

## Geometry (20 problems)

| Problem | Verdict | Notes |
|---|---|---|
| `inmo_2003_5` | L | The reference uses side lengths and a Heron function. All three models use vertex points (`dist`). Faithful, but BEq+ would have to construct a triangle with given sides. |
| `inmo_2013_1` | R, M(DS) | The reference's `(Γ₁ : Sphere P := Sphere.mk O₁ r₁)` is a free argument, so `R` is unconstrained and the conclusion fails [num]. The informal text is garbled (it says `l₂` is tangent to Γ₂ through Γ₂'s own centre). DeepSeek follows it literally, which forces `Q = Γ₂.center` [Lean] and makes the statement degenerate. |
| `inmo_2018_3` | R(loose), M(Q,D), L(G) | The reference lacks `C ≠ A` and `E ≠ B`. Qwen puts `sorry` inside the statement (`⟨![O₁,A,O₂], sorry⟩`). DeepSeek states `∃ C D E F …` instead of `∀`, which is weaker [hand]. GLM is faithful, with `Sphere` and `circumsphere` instead of `dist = r` and `Concyclic`. |
| `inmo_2008_4` | R, M(Q) | The reference parses as `(distinct ∧ angle₁) ∨ angle₂ ∨ angle₃`, trivially true with `p₁=p₂=p₃=(0,0)` [Lean]. Qwen quantifies `∃ color`. DeepSeek and GLM are faithful. |
| `rmo_2013.2_5` | L | DeepSeek is the reference after substituting `p = ∑ a`, with `2·aᵢ < ∑a` instead of `aᵢ < p − aᵢ`. It is a nearest miss, needing arithmetic the battery lacks. Qwen and GLM use polygon vertices. |
| `rmo_2014.4_5` | R | `s.points = ![A,B,C]`, `= ![A,B,D]` and `= ![A,C,D]` all use the same `s`, so `B = C`, contradicting `AffineIndependent`. The reference is vacuous [Lean]. Qwen and GLM use `touchpoint ∅ i` correctly. DeepSeek did not compile. |
| `rmo_2013.1_5` | M(Q), L(D,G) | Qwen puts `D, E` only on the *line* `BC`. Counterexample: A=(0,0), B=(1,0), C=(0,1), D=(−0.5,1.5), E=(2,−1) satisfies every hypothesis and `∠DAE = 135°` [num]. DeepSeek is the reference minus the redundant distinctness facts. GLM uses `AffineIndependent` instead of `¬Collinear`. |
| `inmo_2014_1` | R?, L | The reference has no non-degeneracy and allows `D = B`. With A=0, B=2, C=1, D=B on the real line the `Finset` centroids collapse, the hypotheses hold and `AB = AC` fails [hand]. The models use `Finset.univ.centroid ![…]`, `Cospherical`, `Sbtw`/`Wbtw`. |
| `rmo_2010_5` | R | The reference encodes the reflection `M` by `dist M E = dist A E ∧ dist M F = dist A F` with no `M ≠ A`. `M = A` satisfies it and breaks the conclusion [hand]. All three models encode the reflection correctly (midpoint on `EF` plus perpendicular). DeepSeek concludes `Wbtw B M C`, stronger than "lies on BC"; I did not check whether it holds. |
| `inmo_2011_5` | R(loose), M(D,Q), G ok | The reference has no convexity or ordering, and its angle equality allows either arc's midpoint. DeepSeek uses `SSameSide E C`, which picks the arc containing `C` and `D`, the wrong one [hand]. GLM uses `SOppSide` correctly. Qwen has no ordering. |
| `rmo_2014.5_6` | M(Q), L(G) | Qwen has `(T : Triangle := ⟨![A,B,C], _⟩)`, a free argument, so `D, E, F` are touchpoints of an arbitrary triangle. GLM is faithful (`touchpoint` instead of `dist I D = inradius ∧ D ∈ line`). DeepSeek did not compile. |
| `inmo_2000_4` | R, L | The convexity hypothesis `interior (affineSegment p r) ∩ interior (affineSegment q s) ≠ ∅` is contradictory with `¬Collinear`, so the reference is vacuous [Lean, for `P := V`]. The models use four `SSameSide` conditions, near-identical to each other. |
| `inmo_2004_1` | R, S | Same convexity defect as `inmo_2000_4` [Lean]. The reference also has `Q = midpoint B D`, which with `Q = midpoint K M` forces a parallelogram, not in the problem [hand]. DeepSeek and GLM conclude fewer right angles than the problem's "square". |
| `inmo_2021_5` | S, L | The reference has no convexity. The models add it, which is faithful to the problem but a weaker theorem than the reference. Circle encodings differ. |
| `rmo_2015.2_5` | M(Q,D), L(G) | Qwen and DeepSeek omit non-degeneracy. `C = D = E = A` satisfies everything (two point-subspaces are parallel), giving `AE = 0 ≠ AB` [hand]. GLM adds the `≠` conditions. The reference uses `∃ k, D − E = k • (A − C)` where the models use `∥`. |
| `rmo_2016.1_5` | L, S | All three are faithful. DeepSeek adds `X ≠ Y` and `AffineIndependent ![A,X,Y]`. The centroid, circumcircle and `∃ t` encodings differ. |
| `rmo_2014.5_3` | L, S | All three are faithful. GLM uses a strict `>` for "largest angle" where the reference has `≤`. Perpendicular-bisector, bisector and parallel encodings differ. |
| `inmo_2009_1` | S, L | The reference does not encode "P is interior" and is stated in a vector space `V`. The models add the interior conditions and use a torsor `P`. I do not know whether the reference is true without them. |
| `rmo_2013.4_5` | L | Qwen and DeepSeek are faithful. GLM replaces "H is the incenter of PQR" by three angle-bisector equalities (equivalent in the non-degenerate case) and omits `AffineIndependent ![P,Q,R]`. |
| `inmo_2023_5` | R, L, M?(Q) | The reference has no `0 < n` hypothesis, so at `n = 0` it says `0 < 0` and is false [Lean]. It uses concrete `EuclideanSpace ℝ (Fin 2)`. DeepSeek and GLM use an abstract `V` with `finrank = 2`. Qwen drops the plane assumption, so its statement is probably false in high dimension (unsure). |

**BEq+ on Geometry.** The BEq+ proofs need the convention differences resolved (Sphere versus `dist`, `circumsphere`
versus `Concyclic`, `touchpoint` versus `dist I D = inradius`, `Finset`-literal centroid versus index centroid, `∃ k`
versus `∥`, `V` versus a torsor). None of these is in the tactic battery.

**Self-match check.** The reference of `rmo_2015.2_5` against itself fails in BEq+, although `exact base_theorem …` with
explicit arguments proves it. `exact?` hits the heartbeat limit, and `apply base_theorem; intros; tauto` cannot
instantiate `Γ S C D E`, which occur only in hypotheses and not in the conclusion.

---

## Set Theory & Combinatorics (20 problems; the last 9 had the reference's solution in the prompt)

| Problem | Verdict | Notes |
|---|---|---|
| `rmo_2011_2` | L (Q,D), BEq+ **true** (G) | Qwen uses `Function.Bijective` instead of `Perm`. DeepSeek uses `|·|` in ℤ instead of `natAbs`. GLM is essentially the reference. |
| `inmo_2018_2` | M(Q), L(D,G) | Qwen defines `numWays` by a set-builder containing `sorry`, so `t` means nothing. DeepSeek and GLM define `t` by the recursion, where the reference takes `t` with hypotheses `t 0 = 1, t 1 = 2, recurrence`. Equivalent by uniqueness, which BEq+ can't see. GTED is 0.2549 for all three. |
| `inmo_2006_4` | L | All three are faithful. DeepSeek's block definition is the reference's `blockSquares` under a different name (`block`). BEq+ treats two differently named constants as different even when the bodies match. |
| `rmo_2002_4` | DeepSeek: BEq+ true (was L), L for the others | DeepSeek differs from the reference only by `∩ = ∅` instead of `Disjoint`. BEq+ failed under the reference's narrow imports and succeeds under `import Mathlib`. GLM uses `Set.range`, `Set.Icc` and `|·|` in ℤ. Qwen enumerates the second collection differently. |
| `rmo_2001_4` | L | Qwen and DeepSeek use values `1..n` and the image `= Icc 1 n`. GLM adds a `[NeZero n]` instance argument, which BEq+ cannot synthesize from `n = 2k+1`. |
| `inmo_2021_4` | M(Q), R?, L | Qwen's `IsLeast {k | 52 − k ≤ 2} 50` formalizes arithmetic, not the game. DeepSeek and GLM model adaptive strategy trees. The reference uses a non-adaptive question set, which is not the game. |
| `rmo_2016.1_6` | S, L | Qwen and GLM prove an integer ratio `r ≥ 2`, which is stronger than the reference's rational `r` (and true: ratio `1+d` works [hand]). DeepSeek defines the progression explicitly. |
| `rmo_2013.2_6` | L | All three equate ordered pairs of pans with subsets of half the total sum. Equivalent by a counting bijection. GTED is 0.1429 for all. |
| `inmo_2004_6` | R | The reference says that for every `N`, the number of solutions below `N` is odd. `N = 0` has zero solutions [Lean]. The models state the count as the `ncard` of the solution set being odd, which is faithful. |
| `inmo_2020_6` | M(Q), S/L | Qwen's `isHorizontalStromino` tests `j + 1 < 5` in `Fin 5`, where `5 = 0`, so every stromino is `∅`. The theorem is provable trivially [Lean]. DeepSeek is faithful. GLM allows repeated placements, while the reference's `Finset` forbids them. |
| `inmo_2000_6` | L | All three define `f` correctly, and `f` has the same name as the reference's `f`, which the collision rename gives a different constant. GTED is 1.0 for all three, although the bodies of `f` differ. |
| `rmo_2005_4` | L | The "contains block 15" test differs (arithmetic, `[5,1] <:+: digits`, a digit-list split). Equal by computation over 90000 numbers. |
| `inmo_2005_4` | L, M?(G) | Three encodings of "non-increasing digits". GLM has `by sorry` inside the statement (the index proof). GTED is 0.0 for Qwen and DeepSeek. |
| `rmo_2013.3_1` | L | DeepSeek and GLM use `Icc` where the reference has `range \ range`. Qwen counts digit vectors. |
| `inmo_2024_4` | S | The reference gives only the necessary direction. DeepSeek and GLM add achievability of each value (the full "find all values"), a stronger statement. |
| `rmo_2009_4` | L | Total minus all-odd minus all-even (Qwen), set difference (DeepSeek), "has odd digit and even digit" (GLM). |
| `rmo_2013.1_4` | L | The reference has `Set.Finite ∧ Nat.card`, the models `Set.ncard`. DeepSeek and GLM index by `ZMod 10`. |
| `rmo_2015.5_2` | L | Digit counting by `Nat.digits`, `countP`, `count`, against the reference's arithmetic digits. |
| `rmo_2003_4` | Qwen BEq+ **true**, L(D,G) | DeepSeek sums indicators. GLM filters a product of ranges. |
| `inmo_2003_6` | M(Q), L(D,G) | Qwen quantifies over an arbitrary colour type, losing "three colours". With `C := Ticket` and `c := id` the hypotheses hold and the conclusion fails [Lean]. DeepSeek and GLM use a 3-colour inductive. They define their own digit and colour types, which BEq+ cannot match with the reference's. |

## Claude Sonnet 4.6 (refine run, same 40 problems)

Same verdict categories and confidence marks as above. Sonnet 4.6 compiled all 40 outputs; 37 compiled at the first attempt and 3
(`rmo_2015.2_5`, `inmo_2009_1`, `inmo_2021_4`) needed one refinement round.
BEq+ is true only for `rmo_2002_4`. Almost every statement looks faithful, and it avoids many of the traps above: no
default binders for objects, no `Fin 5` wrap-around, the correct arc sides in `inmo_2011_5`. The BEq+ and GTED misses
are therefore mostly the metrics' limits. GTED is 0.00 for `inmo_2018_3`, `inmo_2021_5` and `inmo_2005_4`, which are
faithful, and 0.94 for `rmo_2011_2`, which BEq+ also rejects.

### Geometry

| Problem | Verdict | Notes |
|---|---|---|
| `inmo_2003_5` | L | Vertex points, `dist` for the sides and `½·a·b·sin C` for the area. Faithful, but BEq+ would have to bridge it to the reference's Heron function. |
| `inmo_2013_1` | L | Reads the garbled text as the intended symmetric statement (each tangent line touches the *other* circle), uses `IsExtTangentAt` and `IsTangentAt`. Has no default-binder trap, so it avoids the reference defect (R above). |
| `inmo_2018_3` | L | Faithful. It lists every non-degeneracy condition (`C ≠ A`, `E ≠ B`, `AffineIndependent` for the circumcircle), which the reference lacks. `Sphere` and `circumsphere` instead of `dist = r` and `Concyclic`. |
| `inmo_2008_4` | S | Faithful and stronger than the reference: it adds non-degeneracy of the triangle. The reference is trivially true [Lean], so BEq+ false is correct. |
| `rmo_2013.2_5` | L | Like DeepSeek: the reference with `p` substituted by `∑ a`. A nearest miss. |
| `rmo_2014.4_5` | L | Uses `touchpoint ∅ 0/2/0` of the right triangles, correctly (checked by index). Avoids the reference's repeated-`s` defect. |
| `rmo_2013.1_5` | L | The reference with `AffineIndependent` instead of its `¬Collinear` and the redundant distinctness facts. Same `lineMap` fractions `1/4` and `2/3`. |
| `inmo_2014_1` | S, L | Adds triangle non-degeneracy and uses `Sbtw` (strictly between), which drops the reference's degenerate `D = B`. Weaker than the reference but faithful to the problem. |
| `rmo_2010_5` | L | Encodes the reflection correctly (midpoint on `EF` and `AM ⟂ EF`), avoiding the reference's `M = A` defect. Concludes `Wbtw B M C`, stronger than "on `BC`"; I did not check that it holds. |
| `inmo_2011_5` | L | Picks the arcs correctly (`SOppSide` against the opposite vertex) and assumes a plane (`finrank = 2`). The faithful statement DeepSeek got wrong. |
| `rmo_2014.5_6` | L | `touchpoint ∅ i` for `D, E, F`, `AffineIndependent` for the three small triangles. No free default binder. |
| `inmo_2000_4` | R, L | Four `SSameSide` conditions for convexity, relabeled `A B C D`; hypotheses and conclusion match the problem. BEq+ cannot match it to a vacuous reference. |
| `inmo_2004_1` | R, S | `Q ∈ line BD` and `Q = midpoint K M`, the faithful reading of "BD bisects KM at Q". The reference additionally forces `Q = midpoint B D`. Concludes four equal sides and four right angles. |
| `inmo_2021_5` | S, L | Adds convexity, uses `circumsphere` and `Sbtw C B E` (the extension of `CB` beyond `B`). The reference has neither. |
| `rmo_2015.2_5` | **M** [num] | Drops `C ≠ B` (and `B ≠ D`). With `C = B` the hypotheses hold and the conclusion fails: `Σ` centre `(0,0)` radius 1, `Γ` centre `(1,0)` radius 1, `A = (½, √3/2)`, `B = C = (½, −√3/2)`, `D = (0.8, 0.6)`, `E = (0.8, −0.6)`. Then `DE ∥ AC` (both vertical), `D, E ∈ Σ`, and `AE ≈ 1.50 ≠ AB ≈ 1.73`. It also has no plane assumption. Compiled after one refinement round. |
| `rmo_2016.1_5` | L, S | Adds `finrank = 2`. Centroid by index (`Finset.univ.centroid ![…]`) against the reference's `Finset`-literal centroid. |
| `rmo_2014.5_3` | L | Faithful. `X, Y` on the line `AC` with equal distances (reference: strictly between plus an orthogonal projection), `Sbtw` for `D, E`, `∥` for the last condition. |
| `inmo_2009_1` | S, L | Adds the interior conditions (`SSameSide` for all three sides) in a torsor, where the reference is in a vector space without them. Compiled after one refinement round. |
| `rmo_2013.4_5` | L | `Triangle.orthocenter` and a reflection via midpoint plus perpendicular. `Sphere` through three points for the circumcircles. Faithful, with no degenerate case I could find except a right angle at `B`. |
| `inmo_2023_5` | M?, R | No plane assumption (arbitrary `P`), so the statement may be false in high dimension (unsure). It adds `1 ≤ n`, which the reference lacks, and the reference is false at `n = 0` [Lean]. |

### Set Theory & Combinatorics

| Problem | Verdict | Notes |
|---|---|---|
| `rmo_2011_2` | L | `\|·\|` in ℤ instead of `natAbs`, otherwise the reference. GTED is 0.94, one lemma away. |
| `inmo_2018_2` | L | Defines the count by the recurrence `t₀=1, t₁=2, tₙ₊₂ = 2tₙ₊₁ + tₙ` (correct) where the reference assumes a `t` with that recurrence. Equivalent by uniqueness, which BEq+ can't see. |
| `inmo_2006_4` | L | The same four squares as a `Finset` literal, with no helper. The reference has a helper `blockSquares` built from a list. |
| `rmo_2002_4` | BEq+ **true** | Differs from the reference by only `6 ≤ max` instead of `max ≥ 6`. |
| `rmo_2001_4` | L | Values in ℕ with `image (a i) = Icc 1 n`, where the reference uses `Fin n` and `Bijective`. Faithful. |
| `inmo_2021_4` | L | Models the game as an adaptive strategy tree with `q` questions, and states `∀ q, (∃ winning strategy) ↔ 50 ≤ q`. More faithful to the problem than the reference's non-adaptive set of questions. |
| `rmo_2016.1_6` | S | Takes a strictly positive integer difference and concludes a rational ratio `r > 1`. Slightly stronger than the reference's `r`, and true (ratio `1 + d/a₀`) [hand]. |
| `rmo_2013.2_6` | L | Counts subsets of `{1..n}` with sum `n(n+1)/4`, which equals the number of ordered pan placements. The ℕ floor division is right only when `4 ∣ n(n+1)`, which holds for `n = 99, 100`, so the helper is wrong for some other `n` while the theorem is right. |
| `inmo_2004_6` | L | `Odd (Nat.card …)` of the solution set (also forces finiteness). Faithful, where the reference is false at `N = 0`. |
| `inmo_2020_6` | S, L | Strominos as `Finset`s given by `hStromino`/`vStromino` with `j : Fin 3`, so no wrap-around error. `Fin 16 → Finset` allows repeated identical placements, where the reference's `Finset` forbids them. Whether identical placements are allowed in the problem is not clear. |
| `inmo_2000_6` | L | `triangleCount` has a different name and a different body from the reference's `f`. |
| `rmo_2005_4` | L | `List.IsInfix [5,1] (Nat.digits 10 n)` is right because `digits` is little-endian. |
| `inmo_2005_4` | L | `(Nat.digits 10 n).Sorted (· ≤ ·)` for "non-increasing left to right" is also right for the same reason. GTED is 0.00. |
| `rmo_2013.3_1` | L | `Icc` and `Nat.digits` against the reference's `range \ range`. |
| `inmo_2024_4` | S | States the full "find all values" set equality `{v \| …} = {1, 2, 2024}`, including that each value is achievable. The reference gives only the necessary direction. |
| `rmo_2009_4` | L | Has-an-odd-digit and has-an-even-digit over `Nat.digits`. |
| `rmo_2013.1_4` | L | `Set.ncard`, with the index `i + 1` wrapping in `Fin 10`. Equal to the reference by computation only. |
| `rmo_2015.5_2` | L | `5 ∈ Nat.digits` and `count 3 ≤ 1`. |
| `rmo_2003_4` | L | `Finset` over `range 101 ×ˢ …` where the reference uses a `Set.ncard`. |
| `inmo_2003_6` | L | Three-constructor colour type and `Fin 3` digits (0, 1, 2 for 1, 2, 3), with the three tickets encoded correctly. The conclusion gives the colour (red), which was in the prompt. Avoids Qwen's arbitrary colour type. |

## Appendix: Lean checks

All compiled on `lean-4.22` with `import Mathlib`.

```lean
-- inmo_2008_4: the reference is trivially true
fun _ _ _ _ => ⟨(0,0), (0,0), (0,0), Or.inr (Or.inl (by simp))⟩

-- rmo_2014.4_5: the reference's hypotheses are contradictory (after `exfalso`)
have h1 := congrFun (h_circ_ABC.symm.trans h_circ_ABD) 2
have h2 := congrFun (h_circ_ABD.symm.trans h_circ_ACD) 1
simp at h1 h2
subst h2
have := hABC.injective.ne (show (1 : Fin 3) ≠ 2 by decide)
simp at this

-- inmo_2000_4 / inmo_2004_1: the convexity hypothesis is contradictory (shown for P := V)
example {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] (p q r s : V)
  (h_convex : ¬ Collinear ℝ {p, q, r} ∧ ¬ Collinear ℝ {q, r, s} ∧
    interior (affineSegment ℝ p r) ∩ interior (affineSegment ℝ q s) ≠ ∅) : False := by
  obtain ⟨h1, -, h3⟩ := h_convex
  apply h3
  rw [Set.eq_empty_iff_forall_notMem]
  rintro x ⟨hx, -⟩
  rw [affineSegment_eq_segment, ← convexHull_pair] at hx
  have htop := affineSpan_eq_top_of_nonempty_interior (s := {p, r}) ⟨x, hx⟩
  have hq : q ∈ affineSpan ℝ {p, r} := by rw [htop]; trivial
  have := collinear_insert_of_mem_affineSpan_pair hq
  apply h1
  simpa [Set.insert_comm] using this

-- inmo_2013_1 (DeepSeek): tangent line through its own centre forces Q = centre
example (Γ : Sphere P) (Q : P) (l : AffineSubspace ℝ P) (h : Γ.IsTangentAt Q l) (hc : Γ.center ∈ l) :
    Q = Γ.center := by
  have h1 : Γ.center ∈ Γ.orthRadius Q := h.le_orthRadius hc
  rw [Sphere.mem_orthRadius_iff_inner_left] at h1
  have h3 : inner ℝ (-(Q -ᵥ Γ.center)) (Q -ᵥ Γ.center) = 0 := by rwa [neg_vsub_eq_vsub_rev]
  rw [inner_neg_left, neg_eq_zero, inner_self_eq_zero, vsub_eq_zero_iff_eq] at h3
  exact h3

-- inmo_2004_6: the reference ("for every N the count below N is odd") fails at N = 0
example : ¬ (∀ (N : ℕ) [Fintype (Sol N)], Fintype.card (Sol N) % 2 = 1) := by
  intro h
  haveI : IsEmpty (Sol 0) := ⟨fun ⟨p, _⟩ => p.1.elim0⟩
  haveI : Fintype (Sol 0) := Fintype.ofIsEmpty
  have := h 0
  simp at this

-- inmo_2020_6 (Qwen): every "stromino" is empty, so the theorem is provable trivially
rintro ⟨p, hv, hc⟩
have hE : ∀ k, p k = ∅ := by
  intro k
  obtain ⟨i, j, h⟩ := hv k
  have key : ∀ i j : Fin 5, isHorizontalStromino i j = ∅ ∧ isVerticalStromino i j = ∅ := by decide
  rcases h with h | h
  · rw [h]; exact (key i j).1
  · rw [h]; exact (key i j).2
have h1 := (hc (0, 0)).1
simp [hE] at h1

-- inmo_2023_5: the reference is false at n = 0 (0 < 0)
def Stmt : Prop := ∀ (n : ℕ) (p : Fin n → EuclideanSpace ℝ (Fin 2)), Function.Injective p →
    (Finset.image (fun IJ : { ij : Fin n × Fin n // ij.fst < ij.snd } =>
        Int.floor ((Real.log (dist (p IJ.val.fst) (p IJ.val.snd))) / Real.log 2))
      (Finset.univ : Finset { ij : Fin n × Fin n // ij.fst < ij.snd })).card < 2 * n
example : ¬ Stmt := by
  intro h
  have := h 0 (fun i => i.elim0) (fun i => i.elim0)
  simp at this

-- inmo_2003_6 (Qwen): arbitrary colour type; C := Ticket, c := id refutes it (decide / native_decide at the end)
```
