# Mathlib cheat sheet: formalizing olympiad Geometry theorem statements in Lean 4

Scope: only what is needed to WRITE THE STATEMENT of plane-geometry olympiad problems
(triangles, quadrilaterals, circles, tangency, centres of a triangle, angles, ratios, parallel/perpendicular,
areas, counting problems about lines/points, regular polygons). Nothing about tactics or proofs.

This documentation was written against the Mathlib tree supplied (a very recent snapshot: it contains
`Affine.Simplex.incenter`, `EuclideanGeometry.Sphere.IsTangentAt`, `Sphere.IsDiameter`, and `inner` takes the
scalar field explicitly, `inner ℝ x y`). Every name below was checked against that tree.

Mathlib has NO built-in notion of: polygon / convex polygon / cyclic polygon, angle bisector, triangle area,
nine-point circle, Ceva/Menelaus, "ratio of segments". These must be encoded by hand with the idioms in section 2.1.

---------------------------------------------------------------------------------------------------

## 1. Installation & Import

### 1.1 Which import to use

Simplest and always correct: `import Mathlib` (everything below is then available).

If you want minimal imports (all paths verified to exist):

| Topic | Import |
|---|---|
| Points, `-ᵥ`, `+ᵥ`, `midpoint`, `lineMap` | `Mathlib.LinearAlgebra.AffineSpace.Midpoint`, `Mathlib.LinearAlgebra.AffineSpace.AffineMap` |
| `affineSpan`, `line[ℝ, A, B]`, `AffineSubspace` | `Mathlib.LinearAlgebra.AffineSpace.AffineSubspace.Defs` (+ `.Basic` for `Parallel`, `∥`) |
| `Collinear`, `Coplanar` | `Mathlib.LinearAlgebra.AffineSpace.FiniteDimensional` |
| `AffineIndependent`, `Affine.Simplex`, `Affine.Triangle` | `Mathlib.LinearAlgebra.AffineSpace.Independent` |
| `Finset.centroid` | `Mathlib.LinearAlgebra.AffineSpace.Combination` |
| `Wbtw`, `Sbtw` ("B lies between A and C") | `Mathlib.Analysis.Convex.Between` |
| `s.SSameSide`, `s.SOppSide`, `WSameSide`, `WOppSide` | `Mathlib.Analysis.Convex.Side` |
| `segment`, `openSegment`, `[A -[ℝ] B]` | `Mathlib.Analysis.Convex.Segment` |
| `convexHull`, `Convex`, `ConvexIndependent` | `Mathlib.Analysis.Convex.Hull`, `Mathlib.Analysis.Convex.Independent` |
| `dist`, `NormedAddTorsor`, `dist_eq_norm_vsub` | `Mathlib.Analysis.Normed.Group.AddTorsor` |
| `EuclideanSpace ℝ (Fin 2)`, `!₂[x, y]` | `Mathlib.Analysis.InnerProductSpace.PiL2` |
| `Affine.Simplex.Equilateral/Scalene/Regular` | `Mathlib.Analysis.Normed.Affine.Simplex` |
| Unoriented angle `∠` | `Mathlib.Geometry.Euclidean.Angle.Unoriented.Affine` (vectors: `...Unoriented.Basic`) |
| Oriented angle `∡`, rotation | `Mathlib.Geometry.Euclidean.Angle.Oriented.Affine`, `...Oriented.Rotation` |
| Spheres/circles (`Sphere`, `Cospherical`, `Concyclic`, `IsDiameter`) | `Mathlib.Geometry.Euclidean.Sphere.Basic` |
| Tangency (`IsTangentAt`, `IsExtTangent`, ...) | `Mathlib.Geometry.Euclidean.Sphere.Tangent` |
| Power of a point, Ptolemy, second intersection | `...Sphere.Power`, `...Sphere.Ptolemy`, `...Sphere.SecondInter` |
| Inscribed angle theorem (oriented) | `Mathlib.Geometry.Euclidean.Angle.Sphere` |
| Circumcenter/circumradius/circumsphere | `Mathlib.Geometry.Euclidean.Circumcenter` |
| Incenter/excenter/inradius/exradius/touchpoint | `Mathlib.Geometry.Euclidean.Incenter` |
| Altitude, altitude foot, height | `Mathlib.Geometry.Euclidean.Altitude` |
| Orthocenter, Monge point, `OrthocentricSystem` | `Mathlib.Geometry.Euclidean.MongePoint` |
| Law of cosines/sines, Stewart, Apollonius, angle sum | `Mathlib.Geometry.Euclidean.Triangle` |
| Orthogonal projection onto a line/plane, `reflection` | `Mathlib.Geometry.Euclidean.Projection` |
| Perpendicular bisector | `Mathlib.Geometry.Euclidean.PerpBisector` |
| Inversion | `Mathlib.Geometry.Euclidean.Inversion.Basic` |
| `Congruent` (`≅`), `Similar` (`∼`) on families of points | `Mathlib.Topology.MetricSpace.Congruence`, `Mathlib.Topology.MetricSpace.Similarity` |
| `MeasureTheory.volume` on the plane (for areas) | `Mathlib.MeasureTheory.Measure.Haar.OfBasis`, `Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar` |
| Orientation/area form of 2D inner product space | `Mathlib.Analysis.InnerProductSpace.TwoDim` |
| `Real.pi`, `Real.sin`, `Real.cos`, `Real.arccos` | `Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic` / `...Inverse` |
| `Complex.exp`, roots of unity | `Mathlib.Data.Complex.Exponential`, `Mathlib.RingTheory.RootsOfUnity.Complex` |

### 1.2 Standard header (copy this)

State every problem in a GENERAL Euclidean affine space: points are `A B C : P`, vectors live in `V`, and NO
dimension is fixed. This is the preferred form, because the problems are meant to be stated in a general Euclidean
setting. The two types are declared once with a `variable` block; `variable` lines (and `open`, `noncomputable section`)
are allowed before the theorem.

```lean
import Mathlib

noncomputable section
open Real EuclideanGeometry   -- π ; ∠, ∡, Sphere, Cospherical, orthogonalProjection, reflection, ...
open scoped Affine            -- ∥  (parallel)

variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MetricSpace P] [NormedAddTorsor V P]

-- "Let ABC be a triangle, `D` a point of segment `BC`..." : points are `P`, nothing else is assumed.
theorem header_demo (A B C : P) (h : ¬ Collinear ℝ {A, B, C}) : ∠ B A C < π := by
  sorry
```

Add dimension-2 hypotheses to a single statement ONLY when the problem genuinely needs the plane (oriented angles
`∡`, "the plane is divided into regions", a count of intersection points, ...), as extra instance arguments of that
theorem: `[Fact (Module.finrank ℝ V = 2)]`, and additionally `[Module.Oriented ℝ V (Fin 2)]` for oriented angles
(example 3.6). Never replace `P` by a concrete space such as `EuclideanSpace ℝ (Fin 2)` or `ℂ`: that is a different,
weaker statement. If a problem mentions a point called `P`, rename that point (`P₁`, `P'`), since `P` is the type.

### 1.3 Notation and the namespace/scope each one needs

| Notation | Meaning | Needs |
|---|---|---|
| `∠ A B C` | unoriented angle at `B` between rays `BA` and `BC`, value in `[0, π]` (a `ℝ`) | `open EuclideanGeometry` (or `open scoped EuclideanGeometry`) |
| `∡ A B C` | oriented angle at `B`, a `Real.Angle` (ℝ mod 2π) | `open EuclideanGeometry`; plane must be oriented (see 3.x) |
| `π` | `Real.pi` | `open Real` or `open scoped Real` |
| `line[ℝ, A, B]` | the line through `A` and `B` as `AffineSubspace ℝ P` (= `affineSpan ℝ {A, B}`) | global notation, no `open` needed; the field `ℝ` is mandatory |
| `l₁ ∥ l₂` | `AffineSubspace.Parallel` | `open scoped Affine` |
| `⟪x, y⟫` | real inner product (= `inner ℝ x y`) | `open scoped RealInnerProductSpace`. You may always write `inner ℝ x y` instead. |
| `[A -[ℝ] B]` | `segment ℝ A B` (closed segment as a `Set`) | `open scoped Convex` |
| `A -ᵥ B`, `v +ᵥ A` | vector from `B` to `A`; translate a point by a vector | global (for `EuclideanSpace`/`ℂ`, `-ᵥ` is just `-`) |
| `X ≅ Y` (`Congruent`), `X ∼ Y` (`Similar`) | congruence/similarity of indexed families of points | `open scoped Congruent` / `open scoped Similar` |
| `!₂[x, y]` | a point of `EuclideanSpace ℝ (Fin 2)` (only for problems given in coordinates, see 2.9) | global (needs PiL2 import) |
| `Sᶜ`, `Kᗮ`, `U ⟂ V` | complement; orthogonal complement of submodule; submodules orthogonal | `ᗮ` and `⟂` global |
| `s.IsTangentAt p l`, `T.circumcenter`, ... | dot-notation, no `open` needed | — |

Do NOT `open InnerProductGeometry` together with `open EuclideanGeometry`: both define `angle` (the former for
vectors, the latter for points) and the name becomes ambiguous. Use the `∠` notation for points.

---------------------------------------------------------------------------------------------------

## 2. Available Namespaces and Symbols

### 2.0 The type setup (the single most important thing)

A general Euclidean affine space is a pair of types `V` (vectors) and `P` (points), declared once in a `variable` block (see 1.2):
```text
variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [MetricSpace P] [NormedAddTorsor V P]
```
Points are written `A B C : P` and vectors are elements of `V` (`A -ᵥ B : V`); `V` is inferred from `P` automatically.
No dimension is fixed: this is the default and preferred setting for every problem. Every angle/circle/triangle
definition below is stated for such `V`, `P`. Only when the problem genuinely needs dimension 2 add, as extra
hypotheses of that theorem, `[Fact (Module.finrank ℝ V = 2)]` (and `[Module.Oriented ℝ V (Fin 2)]` for oriented
angles `∡`, rotations, `areaForm`); never swap `P` for a concrete plane.
`MeasureTheory.volume` does not exist on a generic `P` (no measure), so express areas with side lengths and `Real.sin` of an angle (2.1, 2.9).

### 2.1 Cookbook: sample phrase  ->  Lean

(Write `A B C ... : P` with the `variable` block of 1.2; every hypothesis below is a Lean `Prop`.)

| Informal | Lean |
|---|---|
| length `AB` | `dist A B` |
| `AB = AC`, `AB > AC` | `dist A B = dist A C`, `dist A B > dist A C` |
| `AB = 3 CD` | `dist A B = 3 * dist C D` |
| ratio `BS/SD = r` (see pitfall: division by 0) | `dist B S / dist S D = r`, or safer `dist B S = r * dist S D` |
| ratio `5 : 10 : 13` of sides `a,b,c` | `∃ k > 0, a = 5*k ∧ b = 10*k ∧ c = 13*k` (with `a := dist B C`, ... ), "in some order": a disjunction over permutations |
| `M` is the midpoint of `BC` | `M = midpoint ℝ B C` |
| `B` lies on segment `AC` (possibly endpoints) | `Wbtw ℝ A B C`  (or `B ∈ segment ℝ A C`) |
| `B` strictly between `A` and `C` | `Sbtw ℝ A B C`  (= `Wbtw ℝ A B C ∧ B ≠ A ∧ B ≠ C`) |
| `D` on side `BC` with `BD = 3 DC` | `D = AffineMap.lineMap B C (3/4 : ℝ)` (since `lineMap B C t = B + t • (C - B)`), or `Sbtw ℝ B D C ∧ dist B D = 3 * dist D C` |
| `D` on line `BC` (anywhere) | `D ∈ line[ℝ, B, C]`  (or `Collinear ℝ {B, C, D}`) |
| `P` on line `AB` beyond `A` | `Sbtw ℝ B A P` (A strictly between B and P) |
| `A, B, C` collinear / not collinear | `Collinear ℝ ({A, B, C} : Set P)` / `¬ Collinear ℝ ({A, B, C} : Set P)` |
| `ABC` is a (non-degenerate) triangle | `AffineIndependent ℝ ![A, B, C]`  (equivalently `¬ Collinear ℝ {A, B, C}`) |
| lines `AB` and `CD` meet at `S` | `S ∈ line[ℝ, A, B] ∧ S ∈ line[ℝ, C, D]` (segments: `Wbtw ℝ A S B ∧ Wbtw ℝ C S D`) |
| three lines concurrent | `∃ X, X ∈ l₁ ∧ X ∈ l₂ ∧ X ∈ l₃` |
| `AB ∥ CD` | `line[ℝ, A, B] ∥ line[ℝ, C, D]`  (equal lines count as parallel!) |
| `AB ⟂ CD` | `inner ℝ (B -ᵥ A) (D -ᵥ C) = 0`  (or `⟪B -ᵥ A, D -ᵥ C⟫ = 0`) |
| `∠ABC = 90°`, i.e. `AB ⟂ BC` | `∠ A B C = π / 2` |
| angle `∠ABC = 120°` | `∠ A B C = 2 * π / 3`;  `60° = π/3`, `30° = π/6`, `45° = π/4`, `d°` = `d * π / 180` |
| `∠ABC = ∠CDE` | `∠ A B C = ∠ C D E` |
| `∠A` of triangle `ABC` | `∠ B A C` (vertex is the MIDDLE argument) |
| `BE ⟂ AD` with lines meeting anywhere | `inner ℝ (E -ᵥ B) (D -ᵥ A) = 0` |
| foot `E` of perpendicular from `P` to line `AC` | `E ∈ line[ℝ, A, C] ∧ inner ℝ (P -ᵥ E) (C -ᵥ A) = 0` (bundled: `EuclideanGeometry.orthogonalProjection line[ℝ, A, C] P`, a subtype, needs coercion `↑`) |
| `AD` is the altitude from `A` | `D ∈ line[ℝ, B, C] ∧ inner ℝ (D -ᵥ A) (C -ᵥ B) = 0` |
| `AM` is a median | `M = midpoint ℝ B C` |
| `AD` is the internal bisector of `∠A` (D on side BC) | `Sbtw ℝ B D C ∧ ∠ B A D = ∠ D A C` (no Mathlib definition) |
| `B'` is the reflection of `B` in line `AD` | `midpoint ℝ B B' ∈ line[ℝ, A, D] ∧ inner ℝ (B' -ᵥ B) (D -ᵥ A) = 0` (bundled: `EuclideanGeometry.reflection line[ℝ, A, D] B`) |
| `P` is the reflection of `Q` in point `M` | `M = midpoint ℝ P Q` (or `Equiv.pointReflection M Q = P`) |
| isosceles with apex `P` | `dist P A = dist P B` |
| equilateral `ABC` | `dist A B = dist B C ∧ dist B C = dist C A`, or `T.Equilateral` for a `T : Affine.Triangle ℝ P` |
| right triangle, right angle at `B` | `∠ A B C = π / 2` |
| acute / obtuse triangle | all three `∠ ... < π / 2` / some `∠ ... > π / 2` |
| `P`, `Q` strictly on the same side of line `AC` | `(line[ℝ, A, C]).SSameSide P Q` |
| `P`, `R` strictly on opposite sides of `AC` | `(line[ℝ, A, C]).SOppSide P R` |
| `P` inside triangle `ABC` | `P ∈ interior (convexHull ℝ {A, B, C})` |
| convex quadrilateral `ABCD` | each side-line has the other two vertices strictly on one side: `(line[ℝ, A, B]).SSameSide C D ∧ (line[ℝ, B, C]).SSameSide D A ∧ (line[ℝ, C, D]).SSameSide A B ∧ (line[ℝ, D, A]).SSameSide B C` |
| convex hexagon/pentagon | same idea for each side; or `ConvexIndependent ℝ ![A, B, C, D, E, F]` (no vertex in the hull of the others; says nothing about vertex ORDER) |
| circle with centre `O` radius `r` | `s : EuclideanGeometry.Sphere P` with `s.center = O`, `s.radius = r`; or just `dist X O = r`; or `Metric.sphere O r` |
| `X` lies on circle `Γ` | `X ∈ Γ` (for `Γ : Sphere P`) |
| `A, B, C, D` concyclic | `Cospherical ({A, B, C, D} : Set P)` (in the plane this is concyclic) |
| `ABCD` inscribed in a circle with centre `O` | `∃ r, dist A O = r ∧ dist B O = r ∧ dist C O = r ∧ dist D O = r`, or `∃ Γ : Sphere P, Γ.center = O ∧ A ∈ Γ ∧ B ∈ Γ ∧ ...` |
| circumcircle `Γ` of triangle `ABC` | `Γ = T.circumsphere` with `T : Affine.Triangle ℝ P` (or just hypotheses `A ∈ Γ`, `B ∈ Γ`, `C ∈ Γ`) |
| `O` circumcentre | `O = T.circumcenter`;  circumradius `R = T.circumradius` |
| incircle / incentre / inradius | `T.insphere`, `T.incenter`, `T.inradius` |
| excentre / exradius opposite vertex `i` | `T.excenter {i}`, `T.exradius {i}` (`i : Fin 3`; `{i}` is a `Finset (Fin 3)`) |
| orthocentre | `Affine.Triangle.orthocenter T` (defined in namespace `Affine.Triangle`, not `Affine.Simplex`; use the explicit name, especially when `T` is an anonymous-constructor expression) |
| centroid | `Finset.univ.centroid ℝ T.points` |
| `H` is the orthocentre (loose points) | `H = Affine.Triangle.orthocenter (⟨![A, B, C], h⟩ : Affine.Triangle ℝ P)` where `h : AffineIndependent ℝ ![A, B, C]` |
| `AB` is a diameter of `Γ` | `Γ.IsDiameter A B` |
| line `ℓ` tangent to `Γ` at `T` | `Γ.IsTangentAt T ℓ` with `ℓ : AffineSubspace ℝ P` (e.g. `line[ℝ, T, X]`) |
| incircle touches `BC` at `K` | `T.insphere.IsTangentAt K line[ℝ, B, C]` (touch point is `T.touchpoint ∅ 0` for side opposite vertex 0) |
| circles `Γ`, `Σ` externally / internally tangent | `Γ.IsExtTangent Σ'` / `Γ.IsIntTangent Σ'` (`Γ₁ Γ₂` names; see pitfalls on `Σ`) |
| circles touch at `X` | `Γ.IsExtTangentAt Σ' X`, `Γ.IsIntTangentAt Σ' X` |
| `Γ` and `Σ` meet at `A`, `B` | `A ∈ Γ ∧ A ∈ Σ' ∧ B ∈ Γ ∧ B ∈ Σ' ∧ A ≠ B` |
| line through `B` meets `Γ` again at `C` | `C ∈ Γ ∧ C ∈ line[ℝ, B, X] ∧ C ≠ B` or `C = Γ.secondInter B (X -ᵥ B)` |
| `O'` lies on `Γ` | `O' ∈ Γ` |
| equal circles | `Γ₁.radius = Γ₂.radius` |
| circle `Γ` inside triangle touching `AB` and `AC` | `Γ.IsTangent line[ℝ, A, B] ∧ Γ.IsTangent line[ℝ, A, C]` plus an "inside" condition, e.g. `Γ.center ∈ interior (convexHull ℝ {A, B, C})` |
| `a, b, c` sides of triangle | `a = dist B C`, `b = dist C A`, `c = dist A B` |
| perimeter | `dist A B + dist B C + dist C A` |
| area of triangle `ABC` | `1/2 * dist A B * dist A C * Real.sin (∠ B A C)` (works in generic `P`); `volume`/shoelace only for the concrete coordinate plane (2.9) |
| area of a convex quadrilateral | sum of the two triangle areas cut by a diagonal (formula above); `MeasureTheory.volume (convexHull ...)` only in the concrete coordinate plane (2.9) |
| triangles `ABC`, `DEF` similar | `Similar ![A, B, C] ![D, E, F]` (`open scoped Similar` gives `![A,B,C] ∼ ![D,E,F]`) |
| triangles congruent | `Congruent ![A, B, C] ![D, E, F]` (notation `≅` after `open scoped Congruent`) |
| rotation by angle `θ` about `O` | `o.rotation θ` on vectors (needs orientation `o`); `(o.rotation θ (A -ᵥ O)) +ᵥ O` |
| homothety with centre `O`, ratio `k` | `AffineMap.homothety O k` |
| `n`-gon `A₁…Aₙ` regular | e.g. in ℂ: vertices `c + r * Complex.exp (2 * π * Complex.I * k / n)` for `k : ℕ`; or hypotheses `∀ i, dist (A i) (A (i+1)) = s` plus cospherical, indexed by `ZMod n` / `Fin n` |
| "number of ..." | `Set.ncard {x | ...}` or `Finset.card`; the answer is stated as `= answer` |
| "find all values of ..." | `{x | property x} = {answer}` (see section 3) |

### 2.2 Points, vectors, affine combinations

* `-ᵥ` (`vsub`), `+ᵥ` (`vadd`): the torsor operations. `A -ᵥ B : V`. `vsub_vadd`, `vadd_vsub`, `vsub_add_vsub_cancel`.
* `midpoint ℝ A B : P`; `midpoint_eq_smul_add`, `dist_left_midpoint`, `dist_midpoint_left`, `dist_midpoint_right`,
  `dist_right_midpoint`, `wbtw_midpoint`, `sbtw_midpoint_of_ne`, `angle_midpoint_eq_pi`.
* `AffineMap.lineMap A B (t : ℝ) : P` = `A + t • (B - A)` (t=0 gives A, t=1 gives B); `AffineMap.lineMap_apply`,
  `dist_lineMap_left : dist (lineMap p₁ p₂ c) p₁ = ‖c‖ * dist p₁ p₂`, `dist_lineMap_right`, `dist_left_lineMap`, `dist_right_lineMap`.
* `AffineMap.homothety c r : P →ᵃ[ℝ] P` (`homothety c r x = r • (x -ᵥ c) +ᵥ c`); `dist_center_homothety`, `dist_homothety_center`.
* `Equiv.pointReflection M : Perm P` (point reflection / central symmetry about `M`); `dist_pointReflection_right`.
* `Finset.centroid ℝ s p`, `Finset.affineCombination ℝ s p w`, `Finset.weightedVSub`; `Finset.centroidWeights`.
* `dist_eq_norm_vsub V A B : dist A B = ‖A -ᵥ B‖`, `dist_eq_norm_vsub' V`.
* `EuclideanGeometry.inner_weightedVSub`, `dist_affineCombination`, `dist_smul_vadd_sq`, `dist_smul_vadd_eq_dist`
  (distance formulas via weights).

### 2.3 Lines, subspaces, collinearity, parallelism

* `affineSpan ℝ (s : Set P) : AffineSubspace ℝ P`; `line[ℝ, A, B]` is notation for `affineSpan ℝ {A, B}`.
  `left_mem_affineSpan_pair`, `right_mem_affineSpan_pair`, `AffineSubspace.mem_affineSpan_pair`,
  `AffineSubspace.direction`, `AffineSubspace.mk' p dir`, `⊓` (intersection; `mem_inf_iff`), `⊤`, `⊥`.
* `Collinear ℝ (s : Set P)` and `Coplanar ℝ s`; `collinear_pair`, `collinear_iff_of_mem`,
  `collinear_iff_exists_forall_eq_smul_vadd`, `Collinear.mem_affineSpan_of_mem_of_ne`,
  `collinear_insert_of_mem_affineSpan_pair`, `Wbtw.collinear`, `collinear_iff_eq_or_eq_or_angle_eq_zero_or_angle_eq_pi`,
  `collinear_iff_eq_or_eq_or_sin_eq_zero`, `coplanar_of_fact_finrank_eq_two`.
* `AffineIndependent ℝ (p : ι → P)`; for three points `affineIndependent_iff_not_collinear_set :
  AffineIndependent ℝ ![p₁, p₂, p₃] ↔ ¬ Collinear ℝ {p₁, p₂, p₃}`.
* `AffineSubspace.Parallel` (`∥`, scoped in `Affine`): `s₁ ∥ s₂ ↔ ∃ v, s₂ = s₁.map (constVAdd ℝ P v)`.
  `Parallel.symm`, `Parallel.trans`, `Parallel.refl`, `Parallel.direction_eq`,
  `affineSpan_pair_parallel_iff_vectorSpan_eq : line[k, p₁, p₂] ∥ line[k, p₃, p₄] ↔ vectorSpan k {p₁, p₂} = vectorSpan k {p₃, p₄}`.
* A line: `l : AffineSubspace ℝ P` with `Module.finrank ℝ l.direction = 1` (add `[Fact (Module.finrank ℝ V = 2)]` if the lines must lie in a plane).
* `AffineSubspace.perpBisector p₁ p₂` (perpendicular bisector as a subspace):
  `mem_perpBisector_iff_dist_eq : c ∈ perpBisector p₁ p₂ ↔ dist c p₁ = dist c p₂`,
  `mem_perpBisector_iff_inner_eq_zero`, `midpoint_mem_perpBisector`, `direction_perpBisector`, `perpBisector_comm`.
* `EuclideanGeometry.inner_vsub_vsub_of_dist_eq_of_dist_eq` (kite diagonals are perpendicular).
* `EuclideanGeometry.orthogonalProjection (s : AffineSubspace ℝ P) : P →ᴬ[ℝ] s` (foot of perpendicular),
  `orthogonalProjection_mem`, `vsub_orthogonalProjection_mem_direction_orthogonal`, `dist_orthogonalProjection_eq_infDist`;
  `EuclideanGeometry.reflection s : P ≃ᵃⁱ[ℝ] P`, `reflection_apply`, `reflection_reflection`, `dist_reflection`,
  `reflection_eq_self_iff`. Both need `[Nonempty s] [s.direction.HasOrthogonalProjection]` (NOT automatic for a generic `P`
  unless `V` is finite-dimensional/complete; if instance search fails supply `haveI : Nonempty line[ℝ, A, D] := ...` or use the
  characterization in the cookbook).
* `AffineSubspace.signedInfDist` (signed distance to a subspace); `Affine.Simplex.signedInfDist` (trilinear coordinates).

### 2.4 Betweenness, segments, sides, convexity

* `Wbtw R x y z : Prop` ("y is weakly between x and z", i.e. `y ∈ affineSegment R x z`, endpoints allowed);
  `Sbtw R x y z := Wbtw R x y z ∧ y ≠ x ∧ y ≠ z`.
  Lemmas: `wbtw_comm`, `sbtw_comm`, `Sbtw.wbtw`, `Sbtw.ne_left`, `Sbtw.ne_right`, `Wbtw.collinear`,
  `wbtw_iff_sameRay_vsub`, `Wbtw.trans_left`, `Wbtw.trans_right`, `Sbtw.angle₁₂₃_eq_pi`,
  `Collinear.wbtw_or_wbtw_or_wbtw`, `wbtw_midpoint`, `wbtw_pointReflection`, `wbtw_lineMap_iff`, `sbtw_lineMap_iff`,
  `mem_segment_iff_wbtw`, `Wbtw.mem_affineSpan`.
* `segment ℝ x y`, `openSegment ℝ x y`, `convexHull ℝ s`, `Convex ℝ s`, `interior`, `closure`, `frontier`.
* Sides of a line: `AffineSubspace.WSameSide s x y`, `SSameSide`, `WOppSide`, `SOppSide`
  (`S` = strict: neither point on `s`; `W` = weak). `sSameSide_comm`, `sOppSide_comm`, `SSameSide.wSameSide`,
  `AffineSubspace.SSameSide.oangle_sign_eq`, `AffineSubspace.SOppSide.oangle_sign_eq_neg`.
* `ConvexIndependent ℝ p` (points in convex position).

### 2.5 Distances and angles

Distance: `dist A B` (real number). `dist_comm`, `dist_nonneg`, `dist_self`, `dist_triangle`, `dist_eq_zero`.
`EuclideanSpace.dist_eq`. Ptolemy inequality `EuclideanGeometry.mul_dist_le_mul_dist_add_mul_dist`.

Unoriented angle (`EuclideanGeometry.angle p₁ p₂ p₃ = ∠ p₁ p₂ p₃ : ℝ`, `0 ≤ ∠ ≤ π`; defined by
`InnerProductGeometry.angle (p₁ -ᵥ p₂) (p₃ -ᵥ p₂) = Real.arccos (⟪x, y⟫ / (‖x‖ * ‖y‖))`; equals `π/2` if a point coincides with the vertex):
* symmetry/range: `angle_comm`, `angle_nonneg`, `angle_le_pi`, `angle_self_of_ne`.
* collinear cases: `angle_eq_pi_iff_sbtw : ∠ p₁ p₂ p₃ = π ↔ Sbtw ℝ p₁ p₂ p₃`, `angle_eq_zero_iff_ne_and_wbtw`,
  `collinear_iff_eq_or_eq_or_angle_eq_zero_or_angle_eq_pi`, `collinear_of_angle_eq_zero`, `collinear_of_angle_eq_pi`,
  `angle_pos_of_not_collinear`, `angle_lt_pi_of_not_collinear`, `angle_ne_zero_of_not_collinear`, `angle_ne_pi_of_not_collinear`,
  `Sbtw.angle₁₂₃_eq_pi`, `Sbtw.angle₂₁₃_eq_zero`, `Wbtw.angle₂₁₃_eq_zero_of_ne` (and the other index permutations).
* supplementary angles: `angle_eq_angle_of_angle_eq_pi`, `angle_add_angle_eq_pi_of_angle_eq_pi`.
* distance/angle bridges: `dist_eq_add_dist_of_angle_eq_pi`, `dist_eq_add_dist_iff_angle_eq_pi`,
  `dist_eq_abs_sub_dist_of_angle_eq_zero`, `angle_midpoint_eq_pi`, `angle_left_midpoint_eq_pi_div_two_of_dist_eq`.
* trig: `cos_eq_zero_iff_angle_eq_pi_div_two`, `sin_pos_of_not_collinear`, `sin_eq_one_iff_angle_eq_pi_div_two`.
* translation/isometry invariance: `angle_const_vadd`, `angle_vadd_const`, `AffineIsometry.angle_map`.
* Right angles (`...Unoriented.RightAngle`): `dist_sq_eq_dist_sq_add_dist_sq_iff_angle_eq_pi_div_two` (Pythagoras iff),
  `cos_angle_of_angle_eq_pi_div_two`, `sin_angle_of_angle_eq_pi_div_two`, `tan_angle_of_angle_eq_pi_div_two`,
  `cos_angle_mul_dist_of_angle_eq_pi_div_two`, `sin_angle_mul_dist_of_angle_eq_pi_div_two`, `angle_lt_pi_div_two_of_angle_eq_pi_div_two`.
* Vector version `InnerProductGeometry.angle x y`: `inner_eq_zero_iff_angle_eq_pi_div_two`, `angle_eq_zero_iff`, `angle_eq_pi_iff`,
  `cos_angle`, `angle_smul_right_of_pos`, `angle_neg_right`.
* Triangle theorems (`Mathlib.Geometry.Euclidean.Triangle`):
  `EuclideanGeometry.law_cos` (= `dist_sq_eq_dist_sq_add_dist_sq_sub_two_mul_dist_mul_dist_mul_cos_angle`),
  `law_sin`, `angle_add_angle_add_angle_eq_pi (p₃) (h : p₂ ≠ p₁) : ∠ p₁ p₂ p₃ + ∠ p₂ p₃ p₁ + ∠ p₃ p₁ p₂ = π`,
  `angle_eq_angle_of_dist_eq` (isosceles => base angles equal), `dist_eq_of_angle_eq_angle_of_angle_ne_pi`,
  `dist_sq_mul_dist_add_dist_sq_mul_dist` (Stewart), `dist_sq_add_dist_sq_eq_two_mul_dist_midpoint_sq_add_half_dist_sq` (Apollonius),
  `dist_mul_of_eq_angle_of_dist_mul` (SAS similarity), `oangle_add_oangle_add_oangle_eq_pi`.

Oriented angle (`EuclideanGeometry.oangle p₁ p₂ p₃ = ∡ p₁ p₂ p₃ : Real.Angle`; zero if a point equals the vertex).
Needs `[Fact (finrank ℝ V = 2)] [Module.Oriented ℝ V (Fin 2)]`.
* `oangle_rev : ∡ p₃ p₂ p₁ = -∡ p₁ p₂ p₃`, `oangle_add`, `oangle_sub_left`, `oangle_add_cyc3`,
  `oangle_eq_pi_iff_sbtw`, `oangle_eq_zero_or_eq_pi_iff_collinear`, `oangle_ne_zero_and_ne_pi_iff_affineIndependent`,
  `two_zsmul_oangle_of_parallel`, `two_zsmul_oangle_of_vectorSpan_eq`, `oangle_eq_oangle_of_dist_eq` (isosceles),
  `angle_eq_abs_oangle_toReal`, `oangle_eq_angle_of_sign_eq_one`, `oangle_swap₁₃_sign`, `oangle_rotate_sign`.
* `Real.Angle` operations: `Real.Angle.toReal`, `.sign`, `.cos`, `.sin`, coercion `((x : ℝ) : Real.Angle)`;
  `Real.Angle.pi_ne_zero`, `(2 : ℤ) • θ` (doubling an angle = angle modulo π; the standard way to say "lines make equal angles").
* Rotation: `Orientation.rotation (o) (θ : Real.Angle) : V ≃ₗᵢ[ℝ] V`, `rotation_apply`, `rotation_pi_div_two`,
  `rotation_oangle_eq_iff_norm_eq`; `EuclideanGeometry.o` is `Module.Oriented.positiveOrientation`.
* Complex plane: `Complex.angle`, `Complex.arg`, `Complex.orientation`.

### 2.6 Circles (`EuclideanGeometry.Sphere`)

```text
structure EuclideanGeometry.Sphere (P : Type*) [MetricSpace P] where
  center : P
  radius : ℝ          -- NOT required to be positive
```
* membership: `p ∈ s ↔ dist p s.center = s.radius` (`EuclideanGeometry.mem_sphere`, `mem_sphere'`); `Sphere.mk c r` / `⟨c, r⟩`; `(s : Set P)` coercion = `Metric.sphere s.center s.radius` (`Sphere.coe_def`).
* `Sphere.ext`, `Sphere.ne_iff`, `Sphere.radius_nonneg_of_mem`, `Sphere.center_eq_iff_eq_of_mem`.
* `Cospherical (ps : Set P) : Prop := ∃ center radius, ∀ p ∈ ps, dist p center = radius`; `cospherical_def`,
  `cospherical_iff_exists_sphere`, `Cospherical.subset`, `cospherical_pair`, `Cospherical.affineIndependent`,
  `Cospherical.affineIndependent_of_ne`.
* `Concyclic ps` (structure: `Cospherical ps ∧ Coplanar ℝ ps`).
* `Sphere.IsDiameter s p₁ p₂` (structure: `p₁ ∈ s` and `midpoint ℝ p₁ p₂ = s.center`); `Sphere.ofDiameter p₁ p₂`,
  `IsDiameter.right_mem`, `IsDiameter.dist_left_right`, `isDiameter_iff_mem_and_mem_and_dist`, `IsDiameter.wbtw`.
* `Sphere.secondInter s p v : P` (second intersection of the line through `p` with direction `v`),
  `secondInter_mem`, `secondInter_collinear`, `secondInter_eq_lineMap`, `Sphere.wbtw_secondInter`, `Sphere.sbtw_secondInter`.
* Facts: `inner_vsub_vsub_of_mem_sphere_of_mem_sphere`, `eq_of_mem_sphere_of_mem_sphere_of_finrank_eq_two` (two circles meet in ≤ 2 points),
  `wbtw_of_collinear_of_dist_center_le_radius`, `sbtw_of_collinear_of_dist_center_lt_radius`.
* Power of a point / Ptolemy: `mul_dist_eq_mul_dist_of_cospherical_of_angle_eq_pi` (chords),
  `mul_dist_eq_mul_dist_of_cospherical_of_angle_eq_zero` (secants), `mul_dist_eq_abs_sub_sq_dist`,
  `mul_dist_add_mul_dist_eq_mul_dist_of_cospherical` (Ptolemy: `a b c d` cospherical, `∠ a p c = π`, `∠ b p d = π`).
* Inscribed angle (oriented): `EuclideanGeometry.Sphere.oangle_center_eq_two_zsmul_oangle` (`∡ p₁ s.center p₃ = 2 • ∡ p₁ p₂ p₃`),
  `Sphere.two_zsmul_oangle_eq`, `Cospherical.two_zsmul_oangle_eq`, converses
  `cospherical_of_two_zsmul_oangle_eq_of_not_collinear`, `concyclic_of_two_zsmul_oangle_eq_of_not_collinear`,
  `cospherical_or_collinear_of_two_zsmul_oangle_eq`, `Sphere.dist_div_sin_oangle_div_two_eq_radius` (law of sines with circumradius).
* Tangency (`Mathlib.Geometry.Euclidean.Sphere.Tangent`), `s : Sphere P`, `as : AffineSubspace ℝ P`:
  * `s.orthRadius p` (affine subspace through `p` orthogonal to the radius vector).
  * `s.IsTangentAt p as` (structure: `p ∈ s`, `p ∈ as`, `as ≤ s.orthRadius p`); `s.IsTangent as := ∃ p, s.IsTangentAt p as`;
    `IsTangentAt.inner_left_eq_zero_of_mem`, `IsTangentAt.eq_of_isTangentAt`, `IsTangent.infDist_eq_radius`,
    `isTangent_iff_isTangentAt_orthogonalProjection`.
  * `s.tangentSet`, `s.tangentsFrom p`, `s.commonTangents s'`, `commonIntTangents`, `commonExtTangents`.
  * `s₁.IsExtTangentAt s₂ p` (`p ∈ s₁`, `p ∈ s₂`, `Wbtw ℝ s₁.center p s₂.center`), `s₁.IsIntTangentAt s₂ p`
    (`Wbtw ℝ s₂.center s₁.center p`: `s₁` inside `s₂`), `s₁.IsExtTangent s₂`, `s₁.IsIntTangent s₂` (exists a touching point).
  * `IsExtTangent.dist_center : dist s₁.center s₂.center = s₁.radius + s₂.radius`,
    `IsIntTangent.dist_center : dist s₁.center s₂.center = s₂.radius - s₁.radius`,
    `isExtTangent_iff_dist_center`, `isIntTangent_iff_dist_center`.
* Inversion: `EuclideanGeometry.inversion c R x`, `inversion_eq_lineMap`, `dist_inversion_center`, `inversion_inversion`.

### 2.7 Triangles and their centres (`Affine.Simplex`, `Affine.Triangle`)

```text
structure Affine.Simplex (k P) (n : ℕ) where        -- n+1 affinely independent points
  points : Fin (n + 1) → P
  independent : AffineIndependent k points
abbrev Affine.Triangle (k P) := Affine.Simplex k P 2   -- vertices T.points 0, T.points 1, T.points 2
```
Construct from three loose points: `(⟨![A, B, C], h⟩ : Affine.Triangle ℝ P)` with `h : AffineIndependent ℝ ![A, B, C]`.
Vertices are `T.points 0 = A`, `T.points 1 = B`, `T.points 2 = C`.

Everything below is called with dot notation on `T : Affine.Triangle ℝ P` (namespace `Affine.Simplex`; all take `ℝ`):

| Object | Lean | Notes |
|---|---|---|
| circumsphere / circle | `T.circumsphere : Sphere P` | `T.mem_circumsphere i : T.points i ∈ T.circumsphere` |
| circumcentre | `T.circumcenter : P` | `T.circumsphere_center`, `T.dist_circumcenter_eq_circumradius i`, `T.eq_circumcenter_of_dist_eq` |
| circumradius | `T.circumradius : ℝ` | `T.circumsphere_radius`, `T.circumradius_pos` |
| incircle | `T.insphere : Sphere P` | `T.insphere = T.exsphere ∅` |
| incentre / inradius | `T.incenter`, `T.inradius` | `T.inradius_pos`, `T.incenter_mem_affineSpan_range`, `T.incenter_eq_affineCombination` |
| excircle opposite vertex `i` | `T.exsphere {i}` | `signs : Finset (Fin 3)`; `T.ExcenterExists signs`; for a triangle `T.excenterExists_singleton (by norm_num : 1 < 2) i` |
| excentre / exradius | `T.excenter {i}`, `T.exradius {i}` | `T.exradius_singleton_pos`; other sign sets give other excircles |
| touch point of (ex)circle with face `i` | `T.touchpoint signs i` | `T.isTangentAt_insphere_touchpoint i`; face `i` is the side opposite vertex `i` |
| orthocentre | `Affine.Triangle.orthocenter T` (namespace `Affine.Triangle`) | `T.orthocenter_mem_altitude`, `T.eq_orthocenter_of_forall_mem_altitude`, `T.dist_orthocenter_reflection_circumcenter` |
| Monge point (n-dim orthocentre) | `s.mongePoint` | for simplices of dim ≥ 2 |
| altitude (line) | `T.altitude i : AffineSubspace ℝ P` | `T.mem_altitude i : T.points i ∈ T.altitude i`, `T.direction_altitude` |
| altitude foot | `T.altitudeFoot i : P` | foot of perpendicular from vertex `i` onto the opposite side |
| height | `T.height i : ℝ` | `= dist (T.points i) (T.altitudeFoot i)`, `T.height_pos` |
| side `i` opposite face | `T.faceOpposite i : Simplex ℝ P 1`; `T.face h` | face spanned by the other two vertices |
| centroid | `Finset.univ.centroid ℝ T.points` | |
| equilateral | `T.Equilateral` (`∃ r, ∀ i j, i ≠ j → dist (T.points i) (T.points j) = r`) | `Equilateral.angle_eq_pi_div_three`, `equilateral_iff_dist_01_eq_02_and_dist_01_eq_12` |
| scalene | `T.Scalene` | `scalene_iff_dist_ne_and_dist_ne_and_dist_ne` |
| regular | `T.Regular` | `Regular.equilateral` |
| acute-angled | `T.AcuteAngled` | `Affine.Triangle.acuteAngled_iff_angle_lt` (needs `Mathlib.Geometry.Euclidean.Simplex`) |
| `OrthocentricSystem s` | `s : Set P`, orthocentre + 3 vertices | `OrthocentricSystem.eq_insert_orthocenter` |

Vertex-index convention for angles of the triangle `T`: angle at `T.points 0` is `∠ (T.points 1) (T.points 0) (T.points 2)`.
Side lengths: `a = dist (T.points 1) (T.points 2)` (opposite vertex 0), `b = dist (T.points 2) (T.points 0)`,
`c = dist (T.points 0) (T.points 1)`.

### 2.8 Similarity, congruence

* `Congruent (v₁ : ι → P₁) (v₂ : ι → P₂) := ∀ i₁ i₂, edist (v₁ i₁) (v₁ i₂) = edist (v₂ i₁) (v₂ i₂)`; scoped infix `≅` (`open scoped Congruent`).
* `Similar v₁ v₂ := ∃ r : ℝ≥0, r ≠ 0 ∧ ∀ i₁ i₂, edist (v₁ i₁) (v₁ i₂) = r * edist (v₂ i₁) (v₂ i₂)`; scoped infix `∼` (`open scoped Similar`).
  Use with `![A, B, C]`. Lemmas `Similar.refl/symm/trans`, `Congruent.similar`, `similar_iff_exists_pairwise_edist_eq`.
* `Congruent`/`Similar` are about the correspondence `A↔D, B↔E, C↔F` in the order given.

### 2.9 Area, signed area, and the concrete coordinate plane (only if a problem is given in coordinates)

* Areas in generic `P`: `1/2 * dist A B * dist A C * Real.sin (∠ B A C)` for a triangle; polygons by cutting into triangles.
  Signed area in an oriented plane (extra hypotheses `[Fact (Module.finrank ℝ V = 2)] [Module.Oriented ℝ V (Fin 2)]`):
  `Orientation.areaForm o x y` (`(o.areaForm (B -ᵥ A) (C -ᵥ A)) / 2` = signed area of `ABC`).
* Only if a problem is GIVEN in coordinates (points like `(3, 4)`, a curve `y = x^2`, ...) is the concrete plane appropriate.
  Then use `EuclideanSpace ℝ (Fin 2)` (L2 distance), never `ℝ × ℝ` (sup metric). For `A : EuclideanSpace ℝ (Fin 2)`,
  `A 0`, `A 1` are the coordinates, points are built with `!₂[x, y]` (= `WithLp.toLp 2 ![x, y]`), and
  `EuclideanSpace.dist_eq : dist x y = √(∑ i, dist (x i) (y i) ^ 2)`. Lebesgue measure `MeasureTheory.volume` exists on it
  (value in `ENNReal`; `.toReal` for a real number), so a convex polygon has area `volume (convexHull ℝ vertices)`;
  shoelace: `|(A 0 * B 1 - B 0 * A 1) + (B 0 * C 1 - C 0 * B 1) + (C 0 * A 1 - A 0 * C 1)| / 2`.
  `EuclideanSpace.volume_ball`, `InnerProductSpace.volume_ball`, `EuclideanSpace.volume_preserving_measurableEquiv`.
  The complex plane `ℂ` is likewise a concrete plane (`dist z w = ‖z - w‖`, `∠ z w u` works, `Complex.exp`, `Complex.I`);
  use it only for statements phrased with complex numbers.

```lean
import Mathlib

open MeasureTheory

-- Coordinates only: the triangle with vertices (0,0), (4,0), (0,3) has area 6.
theorem ex_coordinate_area :
    volume (convexHull ℝ ({!₂[0, 0], !₂[4, 0], !₂[0, 3]} : Set (EuclideanSpace ℝ (Fin 2)))) = 6 := by
  sorry
```

### 2.10 Support for counting / number-theory style geometry questions

`Set.ncard`, `Finset.card`, `Finset.filter`, `Nat.Prime`, `Nat.choose`, `Fin n`, `ZMod n`, `Set.Icc`, `Finset.Icc`, `Finset.range`,
`Real.sqrt`, `Real.sin/cos/tan`, `Real.arccos`, `Real.sqrt` notation `√`. Triangle inequality conditions for integer sides:
`a < b + c ∧ b < c + a ∧ c < a + b`; obtuse: `c^2 > a^2 + b^2` (for largest side `c`).

---------------------------------------------------------------------------------------------------

## 3. Minimal Usage Examples

All blocks are complete files (they compile modulo `sorry`, which marks the omitted proofs). Every block uses the same
generic header from 1.2: `variable {V : Type*} {P : Type*} ...`, points `A B C : P`, no dimension fixed. All statements
are illustrative and are NOT the sample problems. Each shows a different formalization idiom.

### 3.1 Points, distances, betweenness, ratios

```lean
import Mathlib

noncomputable section
open Real EuclideanGeometry
open scoped Affine

variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MetricSpace P] [NormedAddTorsor V P]

-- `Q` lies on segment `XY` with `XQ = 2 QY`; conclusion expressed with `dist`.
theorem ex_ratio (X Y Q : P) (hXY : X ≠ Y) (hQ : Wbtw ℝ X Q Y)
    (hr : dist X Q = 2 * dist Q Y) :
    dist X Q = 2 / 3 * dist X Y := by
  sorry

-- The same hypothesis phrased with `lineMap` (`Q = X + (2/3) • (Y - X)`).
theorem ex_ratio' (X Y Q : P) (hQ : Q = AffineMap.lineMap X Y (2 / 3 : ℝ)) :
    dist X Q = 2 * dist Q Y := by
  sorry

-- Vectors: a parallelogram `ABCD` (`AB = DC` as vectors in `V`) has diagonals with a common midpoint.
theorem ex_parallelogram (A B C D : P) (h : B -ᵥ A = C -ᵥ D) :
    midpoint ℝ A C = midpoint ℝ B D := by
  sorry
```

### 3.2 Angles, degrees, right angles, triangles from loose points

```lean
import Mathlib

noncomputable section
open Real EuclideanGeometry
open scoped Affine

variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MetricSpace P] [NormedAddTorsor V P]

-- `∠ A B C` is the angle AT B. 90° = π/2, 30° = π/6 (degrees must be converted to radians by hand).
theorem ex_angles (A B C : P) (hABC : AffineIndependent ℝ ![A, B, C])
    (hB : ∠ A B C = π / 2) (hA : ∠ B A C = π / 6) :
    dist B C = dist A C / 2 := by
  sorry

-- Angle bisector theorem. There is no bisector definition: say `∠ B A D = ∠ D A C` and `D` on segment `BC`.
theorem ex_bisector (A B C D : P) (hABC : AffineIndependent ℝ ![A, B, C])
    (hD : Sbtw ℝ B D C) (hbis : ∠ B A D = ∠ D A C) :
    dist B D * dist A C = dist D C * dist A B := by
  sorry
```

### 3.3 Parallel, perpendicular, foot of perpendicular, reflection (without bundled maps)

```lean
import Mathlib

noncomputable section
open Real EuclideanGeometry
open scoped Affine

variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MetricSpace P] [NormedAddTorsor V P]

-- Parallel lines: `∥` is `AffineSubspace.Parallel`; perpendicularity: inner product of direction vectors is 0.
theorem ex_parallel_perp (A B C D E F : P) (hAB : A ≠ B) (hCD : C ≠ D)
    (hpar : line[ℝ, A, B] ∥ line[ℝ, C, D])
    (hperp : inner ℝ (F -ᵥ E) (B -ᵥ A) = 0) :
    inner ℝ (F -ᵥ E) (D -ᵥ C) = 0 := by
  sorry

-- Foot `H` of the perpendicular from `Q` to line `AB`, stated with membership + orthogonality.
-- Conclusion: Pythagoras.
theorem ex_foot (A B Q H : P) (hAB : A ≠ B)
    (hH : H ∈ line[ℝ, A, B]) (hperp : inner ℝ (Q -ᵥ H) (B -ᵥ A) = 0) :
    dist Q A ^ 2 = dist Q H ^ 2 + dist H A ^ 2 := by
  sorry

-- Reflection `B'` of `B` in the line `AD`: the midpoint of `BB'` is on the line and `BB' ⟂ AD`.
theorem ex_reflection (A D B B' : P) (hAD : A ≠ D)
    (hmid : midpoint ℝ B B' ∈ line[ℝ, A, D])
    (hperp : inner ℝ (B' -ᵥ B) (D -ᵥ A) = 0) :
    dist A B' = dist A B := by
  sorry
```

### 3.4 Triangles with their centres (bundled `Affine.Triangle`)

```lean
import Mathlib

noncomputable section
open Real EuclideanGeometry
open scoped Affine

variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MetricSpace P] [NormedAddTorsor V P]

-- A bundled triangle `T`; its vertices are `T.points 0`, `T.points 1`, `T.points 2`.
theorem ex_equilateral_centres (T : Affine.Triangle ℝ P) (hT : T.Equilateral) :
    T.incenter = T.circumcenter := by
  sorry

-- Exradius opposite vertex 0 (the signs set is `{0} : Finset (Fin 3)`) is larger than the inradius.
theorem ex_exradius (T : Affine.Triangle ℝ P) : T.inradius < T.exradius {0} := by
  sorry

-- Loose points A B C with a non-degeneracy hypothesis, then build the triangle on the fly.
theorem ex_orthocenter (A B C H : P) (hABC : AffineIndependent ℝ ![A, B, C])
    (hH : H = Affine.Triangle.orthocenter (⟨![A, B, C], hABC⟩ : Affine.Triangle ℝ P)) :
    inner ℝ (H -ᵥ A) (C -ᵥ B) = 0 := by
  sorry

-- Circumcircle as a `Sphere`: the circumcentre is at the circumradius from every vertex.
theorem ex_circumcircle (T : Affine.Triangle ℝ P) (X : P) (hX : X ∈ T.circumsphere) :
    dist X T.circumcenter = T.circumradius := by
  sorry

-- Incircle touching side BC (opposite vertex 0) at K; K is the touch point.
theorem ex_incircle_touch (T : Affine.Triangle ℝ P) (K : P) (hK : K = T.touchpoint ∅ 0) :
    T.insphere.IsTangentAt K line[ℝ, T.points 1, T.points 2] := by
  sorry
```

### 3.5 Circles, concyclic points, tangency, sides of a line

```lean
import Mathlib

noncomputable section
open Real EuclideanGeometry
open scoped Affine

variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MetricSpace P] [NormedAddTorsor V P]

-- A circle is a `Sphere P` (centre + radius); `A ∈ s` means `dist A s.center = s.radius`.
theorem ex_chord (s : Sphere P) (A B : P) (hA : A ∈ s) (hB : B ∈ s) (hAB : A ≠ B) :
    inner ℝ (midpoint ℝ A B -ᵥ s.center) (B -ᵥ A) = 0 := by
  sorry

-- Concyclic points: `Cospherical` of a `Set`; `SOppSide` = strictly opposite sides of line `AC`.
theorem ex_cyclic_quad (A B C D : P) (hcyc : Cospherical ({A, B, C, D} : Set P))
    (hopp : (line[ℝ, A, C]).SOppSide B D) :
    ∠ A B C + ∠ C D A = π := by
  sorry

-- Internal tangency of two circles with given radii.
theorem ex_internal_tangent (Γ₁ Γ₂ : Sphere P) (h : Γ₁.IsIntTangent Γ₂)
    (h1 : Γ₁.radius = 2) (h2 : Γ₂.radius = 5) :
    dist Γ₁.center Γ₂.center = 3 := by
  sorry

-- Tangent line at `T`: `IsTangentAt` takes a point and an `AffineSubspace` (here the line through T and X).
theorem ex_tangent_line (s : Sphere P) (T X : P) (hX : X ≠ T)
    (hTan : s.IsTangentAt T line[ℝ, T, X]) :
    inner ℝ (X -ᵥ T) (T -ᵥ s.center) = 0 := by
  sorry

-- A circle passing through three given points that is tangent to a line (existence statement).
theorem ex_exists_circle (A B C : P) (ℓ : AffineSubspace ℝ P) :
    ∃ Γ : Sphere P, A ∈ Γ ∧ B ∈ Γ ∧ C ∈ Γ ∧ Γ.IsTangent ℓ := by
  sorry

-- A convex quadrilateral, encoded by "the other two vertices lie strictly on one side of each side-line".
def ConvexQuad (A B C D : P) : Prop :=
  (line[ℝ, A, B]).SSameSide C D ∧ (line[ℝ, B, C]).SSameSide D A ∧
  (line[ℝ, C, D]).SSameSide A B ∧ (line[ℝ, D, A]).SSameSide B C

theorem ex_convex_quad (A B C D : P) (h : ConvexQuad A B C D)
    (hsum : ∠ D A B + ∠ A B C = π) :
    line[ℝ, A, D] ∥ line[ℝ, B, C] := by
  sorry
```

### 3.6 Oriented angles: the plane is an EXTRA hypothesis, `P` stays generic

```lean
import Mathlib

noncomputable section
open Real EuclideanGeometry

variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MetricSpace P] [NormedAddTorsor V P]

-- `∡` needs dimension 2 and an orientation: add them as instance arguments of THIS theorem only.
-- `(2 : ℤ) • ∡ ...` is the angle between LINES (mod π): the usual way to state concyclicity robustly.
theorem ex_oriented [Fact (Module.finrank ℝ V = 2)] [Module.Oriented ℝ V (Fin 2)]
    (A B C D : P) (h : (2 : ℤ) • ∡ A B D = (2 : ℤ) • ∡ A C D)
    (hn : ¬ Collinear ℝ ({A, B, D} : Set P)) :
    Cospherical ({A, B, C, D} : Set P) := by
  sorry

-- To compare an oriented angle with a number, coerce the real into `Real.Angle`.
theorem ex_oriented_right [Fact (Module.finrank ℝ V = 2)] [Module.Oriented ℝ V (Fin 2)]
    (A B C : P) (h : ∡ A B C = ((π / 2 : ℝ) : Real.Angle)) :
    ∠ A B C = π / 2 := by
  sorry
```

### 3.7 Areas, regular polygons, counting, collections of lines, similarity

```lean
import Mathlib

noncomputable section
open Real EuclideanGeometry
open scoped Affine Similar

variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MetricSpace P] [NormedAddTorsor V P]

-- Area of a triangle in a generic space: half the product of two sides and the sine of the angle between them.
theorem ex_area_right (A B C : P) (h : AffineIndependent ℝ ![A, B, C]) (hA : ∠ B A C = π / 2)
    (hAB : dist A B = 3) (hAC : dist A C = 4) :
    1 / 2 * dist A B * dist A C * Real.sin (∠ B A C) = 6 := by
  sorry

-- A regular hexagon `A 0, ..., A 5` (indices in `ZMod 6`, so `A (i + 1)` wraps around): equal sides,
-- all angles 120°. Planarity is a genuine extra hypothesis here, so the plane is added as an instance argument.
theorem ex_regular_hexagon [Fact (Module.finrank ℝ V = 2)] (A : ZMod 6 → P)
    (hside : ∀ i, dist (A i) (A (i + 1)) = dist (A 0) (A 1))
    (hang : ∀ i, ∠ (A i) (A (i + 1)) (A (i + 2)) = 2 * π / 3) :
    dist (A 0) (A 3) = 2 * dist (A 0) (A 1) := by
  sorry

-- Collections of lines: a line is an `AffineSubspace` of direction-dimension 1 (here inside a plane).
-- "no two parallel"; the intersection points of distinct lines of `L`.
theorem ex_lines [Fact (Module.finrank ℝ V = 2)] (L : Finset (AffineSubspace ℝ P))
    (hline : ∀ l ∈ L, Module.finrank ℝ l.direction = 1)
    (hpar : ∀ l ∈ L, ∀ m ∈ L, l ≠ m → ¬ (l ∥ m)) :
    Set.ncard {p : P | ∃ l ∈ L, ∃ m ∈ L, l ≠ m ∧ p ∈ l ∧ p ∈ m} ≤ L.card.choose 2 := by
  sorry
-- "no three concurrent" would be:
--   ∀ l ∈ L, ∀ m ∈ L, ∀ n ∈ L, l ≠ m → m ≠ n → l ≠ n → ¬ ∃ p : P, p ∈ l ∧ p ∈ m ∧ p ∈ n

-- Similar triangles: families `![A, B, C]` and `![D, E, F]`; `∼` needs `open scoped Similar`.
theorem ex_similar (A B C D E F : P) (h : ![A, B, C] ∼ ![D, E, F]) :
    dist A B * dist D F = dist A C * dist D E := by
  sorry

-- Counting problem with an answer placeholder: right triangles with integer sides, hypotenuse ≤ 30.
def answer : ℕ := sorry

theorem ex_count :
    Set.ncard {t : ℕ × ℕ × ℕ | 0 < t.1 ∧ t.1 ≤ t.2.1 ∧ t.2.1 ≤ t.2.2 ∧ t.2.2 ≤ 30 ∧
      t.1 ^ 2 + t.2.1 ^ 2 = t.2.2 ^ 2} = answer := by
  sorry

-- "Find all possible values": the set of values equals a (placeholder) answer set.
theorem ex_find_all :
    {θ : ℝ | ∃ A B C : P, AffineIndependent ℝ ![A, B, C] ∧ dist A B = dist A C ∧
        ∠ A B C = π / 3 ∧ θ = ∠ B A C} = {π / 3} := by
  sorry
```

### 3.8 A full olympiad-style statement (structure to imitate)

```lean
import Mathlib

noncomputable section
open Real EuclideanGeometry
open scoped Affine

variable {V : Type*} {P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MetricSpace P] [NormedAddTorsor V P]

-- "Let ABC be a triangle with circumcentre O and let M be the midpoint of BC. The line through M
--  parallel to AC meets line AB at N. Show that N is the midpoint of AB and that OM is perpendicular to BC."
-- (own statement; shows hypotheses, constructions and a conjunctive conclusion)
theorem ex_olympiad_style (A B C O M N : P)
    (hABC : AffineIndependent ℝ ![A, B, C])
    (hO : O = (⟨![A, B, C], hABC⟩ : Affine.Triangle ℝ P).circumcenter)
    (hM : M = midpoint ℝ B C)
    (hN₁ : N ∈ line[ℝ, A, B])
    (hN₂ : line[ℝ, M, N] ∥ line[ℝ, A, C]) :
    N = midpoint ℝ A B ∧ inner ℝ (M -ᵥ O) (C -ᵥ B) = 0 := by
  sorry
```

---------------------------------------------------------------------------------------------------

## 4. Common Pitfalls & Gotchas

**Types and instances**
1. Default to the generic setting of 1.2 (`variable {V : Type*} {P : Type*} ...`, points `A B C : P`). Do not replace `P` by `EuclideanSpace ℝ (Fin 2)` or `ℂ` unless the problem itself is given in coordinates/complex numbers; and never use `ℝ × ℝ` (it has the sup metric, so `dist`, `∠`, circles would be wrong).
2. `Fact (Module.finrank ℝ V = 2)` and `Module.Oriented ℝ V (Fin 2)` are never inferred: add them as extra instance arguments of the statement, and only when the problem needs the plane (`∡`, rotations, `areaForm`, counting regions/intersection points). Plain `∠`, `dist`, `Sphere`, `Affine.Triangle` need nothing.
3. The type is called `P`, so a point of the problem named `P` must be renamed (`P₁`, `P'`, `X`); keep `A B C ... Q R` for the other points. The `variable` block is also why `V` never appears in the statement: it is inferred from `P`.
4. Only in a problem given in coordinates: points of `EuclideanSpace ℝ (Fin 2)` are wrapped functions, so use `!₂[x, y]` or `WithLp.toLp 2 ![x, y]`; read coordinates with `A 0`, `A 1` (see 2.9).
5. In a statement with several points whose types are not forced, give an ascription: `({A, B, C} : Set P)`; otherwise Lean can fail to infer the set type.
6. `Collinear ℝ s`, `Cospherical s`, `convexHull ℝ s` take a `Set`, not a `Finset`/list; write `({A, B, C} : Set P)`. `Collinear` needs the field explicitly, `Cospherical` does not.
7. A triangle `Affine.Triangle ℝ P` is a bundled structure whose non-degeneracy proof is part of the data. With loose points, hypothesise `AffineIndependent ℝ ![A, B, C]` (or `¬ Collinear ℝ {A, B, C}` and convert with `affineIndependent_iff_not_collinear_set`), then write `(⟨![A, B, C], h⟩ : Affine.Triangle ℝ P)`. Centres (`circumcenter`, `incenter`, ...) are only defined this way; `orthocenter` lives in namespace `Affine.Triangle`, so write `Affine.Triangle.orthocenter (⟨![A, B, C], h⟩ : Affine.Triangle ℝ P)` (the dot form fails on an ascribed anonymous constructor), so a problem about incentres of sub-triangles (e.g. of `ABD`) needs an independence hypothesis for each.
8. Vertex indices are `Fin 3`: `T.points 0, 1, 2`; excircle sign sets are `Finset (Fin 3)` such as `{0}` (exsphere OPPOSITE vertex 0), `∅` is the incircle.
9. Bundled `orthogonalProjection` and `reflection` require `[Nonempty s] [s.direction.HasOrthogonalProjection]` and return a subtype / affine isometry; instance search sometimes fails for `line[ℝ, A, D]`. Prefer the characterization with `∈ line[...]` and `inner = 0` (section 2.1).

**Notation and scopes**
10. `∠`, `∡` need `open EuclideanGeometry` (or `open scoped EuclideanGeometry`); `π` needs `open Real`/`open scoped Real`; `∥` needs `open scoped Affine`; `⟪x, y⟫` needs `open scoped RealInnerProductSpace`; `∼`, `≅` need `open scoped Similar`/`Congruent`.
11. `∠ A B C` has its vertex in the MIDDLE: the angle of triangle ABC at A is `∠ B A C`, at B is `∠ A B C`. Unoriented angle is in `[0, π]`; if a point coincides with the vertex it is `π/2`. Add `A ≠ B` etc. when needed.
12. Degrees must be converted: `120°` is `2 * π / 3` (typed as real). `∡` lives in `Real.Angle` (reals mod 2π); to compare with a real number, coerce: `∡ A B C = ((π / 2 : ℝ) : Real.Angle)`.
13. `inner` takes the field explicitly in this Mathlib: `inner ℝ x y`, not `inner x y`. The `⟪x, y⟫` notation hides this.
14. `line[ℝ, A, B]` is `affineSpan ℝ {A, B}`; if `A = B` it is a single point. State `A ≠ B` when a genuine line is intended. `∥` is reflexive and true for equal lines, so "AB ∥ CD" does not exclude `AB = CD`; add `line[ℝ,A,B] ≠ line[ℝ,C,D]` if the problem needs distinct lines. `∥` is `infixl:50`; wrap in parentheses inside `¬`, `∧`, etc.
15. `Wbtw ℝ A B C` allows `B = A` or `B = C`; use `Sbtw` for "strictly between". "Point on side BC" is usually `Wbtw`; "between" in the sense of a proper point is `Sbtw`. The argument order is (end, middle, end).
16. `Sphere.radius` may be zero or negative; add `0 < Γ.radius` if the circle must be genuine. `Cospherical` in the plane means concyclic but in `ℝ³` means "on a common sphere"; `Concyclic` additionally requires coplanarity. A circle is a `Sphere` (the set `Metric.sphere`), the disc is `Metric.closedBall`.
17. Tangency: `s.IsTangentAt p ℓ` takes an `AffineSubspace` (use `line[ℝ, p, X]`), and a tangent *line* is any subspace `≤ s.orthRadius p`; `IsTangent` quantifies the point. Circle-circle: `IsExtTangent`/`IsIntTangent` (the inner one first: `s₁.IsIntTangent s₂` means `s₁` is inside `s₂`). `IsIntTangent` includes `s₁ = s₂`.
18. Greek letters: `Σ` and `λ` are reserved tokens in Lean 4 (sum types / lambda) and cannot be variable names. Rename `Σ` to `Σ'`, `Γ₂`, `ω` and `λ` to `l`, `ℓ` or `μ`. `Γ`, `Ω`, `ω`, `ℓ`, `α` are fine. Also `π` is `Real.pi` once `Real` is open; do not use it as a variable. Subscripted names `A₁ A₂` are fine; `A'` is fine.

**Numerics and logic**
19. Division by zero is `0` in Lean: `dist B S / dist S D = r` silently holds when `dist S D = 0` and `r = 0`. Safer: `dist B S = r * dist S D` plus non-degeneracy.
20. Natural-number arithmetic: `n / 2` truncates, `n - 1` truncates at 0; cast to `ℝ` with `(n : ℝ)` and write `(1 : ℝ) / 2` when a real is meant. `2 * π / 3` is fine since `π : ℝ`.
21. `Fin n` index arithmetic wraps around mod `n` (useful for polygon vertices `A (i + 1)`), but `Fin 0` is empty and `i + 1` on `Fin n` needs `NeZero n`; consider `ZMod n` or `ℕ`-indexed families with `% n`.
22. "In some order", "if and only if", "find all": use disjunctions over permutations, `↔`, and set equality `{x | P x} = {answer}`. Put a named placeholder `answer` (`def answer : ℝ := sorry`) for the numeric/set answer.
23. Areas: `MeasureTheory.volume` returns `ENNReal`; use `(...).toReal` for real arithmetic. The convex-hull trick is only valid for CONVEX polygons (state convexity). For non-convex ones use the shoelace formula.
24. Mathlib has no polygon, no bisector, no area-of-triangle definition, no Ceva/Menelaus; do not invent names (`EuclideanGeometry.IsBisector`, `Triangle.area`, `Polygon` do not exist). Encode them as in section 2.1.
25. Recent renames: `notMem` (e.g. `SSameSide.left_notMem`), `inner 𝕜 x y`, `IsTangentAt`; deprecated old names (`not_mem`, `inner x y`) will fail. `Affine.Simplex.incenter` requires `[NeZero n]`, automatically satisfied for triangles.
26. `Sbtw ℝ A B C` is about the affine line over `ℝ`; the field argument is not optional. Same for `Collinear ℝ`, `AffineIndependent ℝ`, `midpoint ℝ`, `line[ℝ, A, B]`, `Wbtw ℝ`.
27. `A -ᵥ B` and `A - B` coincide for `EuclideanSpace` and `ℂ`, but for points `A B : P` only `-ᵥ` type-checks (and `A + B` does not exist); always use `-ᵥ`/`+ᵥ` in vector expressions.

---------------------------------------------------------------------------------------------------

## 5. Key Files Structure

```
Mathlib/
├── Geometry/
│   └── Euclidean/
│       ├── Basic.lean                 -- dist_affineCombination, dist_smul_vadd_sq, two circles meet in <= 2 points
│       ├── Angle/
│       │   ├── Unoriented/
│       │   │   ├── Basic.lean         -- InnerProductGeometry.angle (vectors)
│       │   │   ├── Affine.lean        -- EuclideanGeometry.angle, notation ∠, angle/Wbtw/Sbtw/Collinear lemmas
│       │   │   ├── RightAngle.lean    -- ∠ = π/2 : Pythagoras, sin/cos/tan of angles in a right triangle
│       │   │   ├── CrossProduct.lean
│       │   │   └── Conformal.lean
│       │   ├── Oriented/
│       │   │   ├── Basic.lean         -- Orientation.oangle (vectors), Real.Angle
│       │   │   ├── Affine.lean        -- EuclideanGeometry.oangle, notation ∡
│       │   │   ├── Rotation.lean      -- Orientation.rotation
│       │   │   └── RightAngle.lean
│       │   └── Sphere.lean            -- inscribed angle theorem and converse (oriented, mod π)
│       ├── Sphere/
│       │   ├── Basic.lean             -- Sphere, Cospherical, Concyclic, IsDiameter, ofDiameter
│       │   ├── Tangent.lean           -- orthRadius, IsTangentAt, IsTangent, IsExtTangent(At), IsIntTangent(At)
│       │   ├── Power.lean             -- power of a point (chords, secants)
│       │   ├── Ptolemy.lean           -- Ptolemy's theorem
│       │   └── SecondInter.lean       -- Sphere.secondInter
│       ├── Triangle.lean              -- law of cosines/sines, angle sum, Stewart, Apollonius, isosceles
│       ├── Simplex.lean               -- AcuteAngled, Equilateral.angle_eq_pi_div_three
│       ├── Circumcenter.lean          -- circumsphere, circumcenter, circumradius
│       ├── Incenter.lean              -- exsphere, insphere, excenter, incenter, exradius, inradius, touchpoint
│       ├── Altitude.lean              -- altitude, altitudeFoot, height
│       ├── MongePoint.lean            -- mongePoint, Triangle.orthocenter, OrthocentricSystem
│       ├── Projection.lean            -- orthogonalProjection, reflection
│       ├── PerpBisector.lean          -- AffineSubspace.perpBisector
│       ├── SignedDist.lean            -- signedInfDist (trilinear coordinates)
│       └── Inversion/                 -- inversion, Ptolemy inequality
├── LinearAlgebra/AffineSpace/
│   ├── Defs.lean, AffineMap.lean, AffineEquiv.lean   -- torsors, lineMap, homothety
│   ├── Midpoint.lean                                  -- midpoint
│   ├── AffineSubspace/{Defs,Basic}.lean               -- affineSpan, line[k, p, q], Parallel (∥)
│   ├── Independent.lean                               -- AffineIndependent, Affine.Simplex, Affine.Triangle
│   ├── FiniteDimensional.lean                         -- Collinear, Coplanar
│   └── Combination.lean                               -- affineCombination, centroid
├── Analysis/
│   ├── Convex/
│   │   ├── Between.lean               -- Wbtw, Sbtw, affineSegment
│   │   ├── Side.lean                  -- WSameSide, SSameSide, WOppSide, SOppSide
│   │   ├── Segment.lean, Hull.lean, Independent.lean  -- segment, convexHull, ConvexIndependent
│   ├── Normed/
│   │   ├── Group/AddTorsor.lean       -- dist_eq_norm_vsub, NormedAddTorsor
│   │   └── Affine/{AddTorsor,Simplex,Isometry}.lean    -- dist_lineMap_*, dist_midpoint_*, Equilateral/Scalene/Regular
│   ├── InnerProductSpace/
│   │   ├── Defs.lean                  -- inner, ⟪x, y⟫ notations
│   │   ├── PiL2.lean                  -- EuclideanSpace, !₂[...]
│   │   ├── TwoDim.lean                -- areaForm, rightAngleRotation, kahler
│   │   └── Orthogonal.lean, Projection.lean, Subspace.lean
│   ├── Complex/Angle.lean             -- angles in ℂ
│   └── SpecialFunctions/Trigonometric/{Basic,Inverse,Angle}.lean   -- π, sin, cos, arccos, Real.Angle
├── Topology/MetricSpace/
│   ├── Congruence.lean                -- Congruent (≅)
│   └── Similarity.lean                -- Similar (∼)
├── MeasureTheory/Measure/
│   ├── Haar/OfBasis.lean, Haar/InnerProductSpace.lean  -- volume on inner product spaces
│   └── Lebesgue/{EqHaar,VolumeOfBalls}.lean            -- area of discs (π r^2)
└── RingTheory/RootsOfUnity/Complex.lean               -- Complex.isPrimitiveRoot_exp (regular polygons in ℂ)
```
