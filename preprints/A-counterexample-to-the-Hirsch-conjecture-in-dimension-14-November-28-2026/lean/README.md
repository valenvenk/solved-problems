# Lean verification of the two Hirsch counterexamples

The inequalities in Tables 5 and 6 define bounded, full-dimensional simple polytopes. Lean works with their real points. It identifies every facet, gives a witness to the necessity of every inequality, counts all vertices and edges, and computes distances in the edge graph. The poles in dimension $d$ are $e_d$ and $-e_d$.

| Dimension | Facets | Vertices | Edges | Pole distance | Diameter | Unordered pairs at the diameter |
| ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 14 | 28 | 27,968 | 195,776 | 15 | 15 | 2 |
| 15 | 30 | 49,056 | 367,920 | 16 | 16 | 1 |

In dimension 14 the poles form one maximizing pair. The tight rows in Proposition 4 identify the other. In dimension 15 the poles are the unique maximizing pair. For the five-dimensional starting hulls Lean identifies every vertex and counts the facets. For each hull a walk of six ridge crossings joins the bases at heights +1 and −1, and every walk between them has at least six crossings.

| Vertex coordinates | Vertices | Facets | Width |
| --- | ---: | ---: | ---: |
| Table 1 | 19 | 175 | 6 |
| Table 3 | 20 | 190 | 6 |

## Run the verification

From this directory, with Python 3.9 or later and Elan/Lake available, run

```sh
python3 verify-public.py --workers 18
```

The command checks the SHA-256 digests and the files required by the imports, obtains the pinned Mathlib dependencies, and builds all 164 local proof modules in a fresh directory with Lean 4.36.0. It replays each compiled module with `leanchecker`, runs the axiom audit and replays that audit. A first download requires network access. To reuse an installed project with the same toolchain, manifest and dependency cache, append `--project "$PINNED_PROJECT"`, where the variable names that project’s directory. On a 20-core machine the command allows up to 18 concurrent workers. It reduces concurrency when available memory is low.

The compiler reports two style warnings, an unused pattern variable `k` at line 43 of `CoverCheck.lean` and the deprecated lemma name `if_neg` at line 17 of `Ridge.lean`. [CoverCheck.lean](polytope-proofs/CoverCheck.lean#L43) · [Ridge.lean](polytope-proofs/Ridge.lean#L17)

On success the command prints these final lines.

```text
PASS: 16 required results; 13787 local theorems, three allowed axioms
PASS: 164 proof modules compiled and replayed
```

The [file list](PUBLIC-SET.txt) includes the sources, the 1,716 binary inputs and the build and audit files. For an integrity check alone, run `python3 verify-public.py --check-files`. From the result folder, `python3 -B verify/check_lean_data.py` compares the matrices, points and tight rows of the Lean sources below with the certificates in `certs/` and with Proposition 4. [SHA-256 digests](PUBLIC-SHA256SUMS)

## Time and memory

The complete run took **10 min 29 s** on a 20-core NVIDIA GB10 with 121.7 GiB of RAM and the pinned Mathlib dependencies already cached. Up to **16 workers** ran concurrently. Peak memory charged to the run by the Linux cgroup was **14.11 GiB**. The peak observed sum of worker resident sets was **35.39 GiB**, which can count shared pages more than once. [Measured run](public-evidence/full-run.txt)

## Axioms

The audit requires 16 named results and checks the transitive axiom dependencies of all 13,787 local theorems. It permits only `propext` (propositional extensionality), `Classical.choice` and `Quot.sound` (quotient soundness). Proof modules may emit warnings, and warnings are errors when compiling the audit itself. A proof closed with `sorry` depends on the axiom `sorryAx`, which the audit rejects. A new axiom declaration, a compiler-backed decision axiom or a missing required theorem also fails the check. The input checks also reject altered binary data and missing files. [Audit source](PublicAudit.lean) · [Rejection controls](public-evidence/negative-tests.txt)

## Scope in the paper

- **Theorems 3 and 7, Proposition 4, Corollaries 2 and 6.** The two printed inequality polytopes give explicit witnesses to the existence claims. Lean establishes their geometry, the two pole distances, both diameters and every maximizing pair directly from the matrices.
- **Theorems 1 and 5.** Separate declarations give the extreme points, facet counts, two height facets and exact widths of the printed hulls. These files contain no single Lean statement for either theorem as a whole. They do not establish that all lateral facets of the 20-vertex hull are simplices.
- **Construction and other claims.** These proofs do not identify either polytope with the result of lifting its prismatoid, prove Santos’s strong $d$-step theorem (Theorem 9) or prove the edge-link result (Proposition 13). The intermediate lift tables, rounding and deletion experiments, other examples, face vectors, normal-map patterns, layer histograms and increasing-row walk statistics are outside their scope.

## Lean statements

The source links identify each declaration. The definitions below expand `Conclusion`, `DiameterConclusion`, `FaceWalk` and the coordinate inputs.

<table>
<thead><tr><th>Claim</th><th>Passage and content</th><th>Declaration, source and full statement</th></tr></thead>
<tbody>
<tr>
<td>1</td>
<td>Theorem 1 and its proof in Section 3, using Table 1. The declarations identify and count all 19 extreme points, count 175 facets, and give width six between the height +1 and −1 bases.</td>
<td>
<p><a href="polytope-proofs/Geo19.lean#L11"><code>HirschPrism.Example19.extreme_points</code> (Geo19.lean, line 11)</a></p>
<pre><code>theorem extreme_points : (convexHull ℝ (range point)).extremePoints ℝ = range point ∧
  ((convexHull ℝ (range point)).extremePoints ℝ).ncard = 19</code></pre>
<p><a href="polytope-proofs/Count19.lean#L7"><code>HirschPrism.Example19.real_facet_count</code> (Count19.lean, line 7)</a></p>
<pre><code>theorem real_facet_count : {F | Facet Q F}.ncard = 175</code></pre>
<p><a href="polytope-proofs/Final19.lean#L10"><code>HirschPrism.Example19.geometric_width_six</code> (Final19.lean, line 10)</a></p>
<pre><code>theorem geometric_width_six : FaceWalk Q (planeFace Q heightMap 1) (planeFace Q heightMap (-1)) 6 ∧
  ∀ k, FaceWalk Q (planeFace Q heightMap 1) (planeFace Q heightMap (-1)) k → 6 ≤ k</code></pre>
</td>
</tr>
<tr>
<td>2</td>
<td>Corollary 2, existence in dimension 14. The dimension, facet count and diameter of the displayed example give the existential conclusion.</td>
<td>
<p><a href="polytope-proofs/Hirsch14.lean#L35"><code>Hirsch14.paper_polytope</code> (Hirsch14.lean, line 35)</a></p>
<pre><code>theorem paper_polytope : Conclusion</code></pre>
<p><a href="polytope-proofs/FullDiameter14.lean#L8"><code>Hirsch14.paper_diameter</code> (FullDiameter14.lean, line 8)</a></p>
<pre><code>theorem paper_diameter : DiameterConclusion</code></pre>
</td>
</tr>
<tr>
<td>3</td>
<td>Theorem 3 and its proof in Section 4, using Table 5 in Appendix A. Dimension 14, 28 facets, 27,968 vertices, 195,776 edges, simplicity and pole distance 15.</td>
<td>
<p><a href="polytope-proofs/Hirsch14.lean#L35"><code>Hirsch14.paper_polytope</code> (Hirsch14.lean, line 35)</a></p>
<pre><code>theorem paper_polytope : Conclusion</code></pre>
</td>
</tr>
<tr>
<td>4</td>
<td>Proposition 4 gives the second pair’s tight rows. Its proof is in Section 4. Diameter 15 and exactly two maximizing unordered pairs, identified by poles and complementary tight rows. The total number of distinct pairs also follows from the vertex count by choosing two distinct vertices.</td>
<td>
<p><a href="polytope-proofs/FullDiameter14.lean#L8"><code>Hirsch14.paper_diameter</code> (FullDiameter14.lean, line 8)</a></p>
<pre><code>theorem paper_diameter : DiameterConclusion</code></pre>
</td>
</tr>
<tr>
<td>5</td>
<td>Theorem 5 and its proof in Section 5, using Table 3. The declarations identify and count all 20 extreme points, count 190 facets, and give width six between the height +1 and −1 bases.</td>
<td>
<p><a href="polytope-proofs/Geo20.lean#L11"><code>HirschPrism.Example20.extreme_points</code> (Geo20.lean, line 11)</a></p>
<pre><code>theorem extreme_points : (convexHull ℝ (range point)).extremePoints ℝ = range point ∧
  ((convexHull ℝ (range point)).extremePoints ℝ).ncard = 20</code></pre>
<p><a href="polytope-proofs/Count20.lean#L7"><code>HirschPrism.Example20.real_facet_count</code> (Count20.lean, line 7)</a></p>
<pre><code>theorem real_facet_count : {F | Facet Q F}.ncard = 190</code></pre>
<p><a href="polytope-proofs/Final20.lean#L10"><code>HirschPrism.Example20.geometric_width_six</code> (Final20.lean, line 10)</a></p>
<pre><code>theorem geometric_width_six : FaceWalk Q (planeFace Q heightMap 1) (planeFace Q heightMap (-1)) 6 ∧
  ∀ k, FaceWalk Q (planeFace Q heightMap 1) (planeFace Q heightMap (-1)) k → 6 ≤ k</code></pre>
</td>
</tr>
<tr>
<td>6</td>
<td>Corollary 6, existence in dimension 15. The dimension, facet count and diameter of the displayed example give the existential conclusion.</td>
<td>
<p><a href="polytope-proofs/Hirsch15.lean#L35"><code>Hirsch15.paper_polytope</code> (Hirsch15.lean, line 35)</a></p>
<pre><code>theorem paper_polytope : Conclusion</code></pre>
<p><a href="polytope-proofs/FullDiameter15.lean#L7"><code>Hirsch15.paper_diameter</code> (FullDiameter15.lean, line 7)</a></p>
<pre><code>theorem paper_diameter : DiameterConclusion</code></pre>
</td>
</tr>
<tr>
<td>7</td>
<td>Theorem 7 and its proof in Section 5, using Table 6 in Appendix A. Dimension 15, 30 facets, 49,056 vertices, 367,920 edges, simplicity, diameter 16 and the unique unordered pair of poles attaining it.</td>
<td>
<p><a href="polytope-proofs/Hirsch15.lean#L35"><code>Hirsch15.paper_polytope</code> (Hirsch15.lean, line 35)</a></p>
<pre><code>theorem paper_polytope : Conclusion</code></pre>
<p><a href="polytope-proofs/FullDiameter15.lean#L7"><code>Hirsch15.paper_diameter</code> (FullDiameter15.lean, line 7)</a></p>
<pre><code>theorem paper_diameter : DiameterConclusion</code></pre>
</td>
</tr>
</tbody>
</table>

The two `geometric_width_six` statements give a walk of exactly six ridge crossings and quantify over every natural number `k` and every facet walk of that length between the bases. Thus six is the minimum number of ridge crossings. Each `FaceWalk` step joins distinct facets whose intersection has affine dimension three. For the two inequality polytopes, the `lower` and `upper` fields of `Conclusion` count edges by subtracting one from the number of vertices in the walk. The universal lower bound excludes every pole-to-pole walk with fewer than 15 edges in dimension 14 or fewer than 16 in dimension 15. Each upper bound is attained by a walk of the specified length. `DiameterConclusion` uses the graph on actual extreme points and the set of unordered pairs at its diameter.

### The inequalities and their facets

In each dimension, deleting any one inequality admits a point violating it while satisfying every other inequality. The two set equalities identify precisely the same row sections using maximal proper faces and codimension-one convex extreme sets. The bundled geometry statement also places the origin in the interior.

[OpenMath/Polytope/Polytope14GeometryCore.lean:286](polytope-proofs/OpenMath/Polytope/Polytope14GeometryCore.lean#L286)

```lean
namespace Polytope14Geometry
open Set

theorem irredundant (i : Fin 28) :
    ∃ y : Point, 1 < rowEval i y ∧ ∀ j ≠ i, rowEval j y ≤ 1

theorem geometry_facts :
    Bornology.IsBounded P ∧ e14 ∈ P.extremePoints ℝ ∧ -e14 ∈ P.extremePoints ℝ ∧
    (0 : Point) ∈ interior P ∧
    ∀ i, ∃ y : Point, 1 < rowEval i y ∧ ∀ j ≠ i, rowEval j y ≤ 1

theorem all_facets :
    {F | OpenMath.Polytope.IsFacet P F} = Set.range (OpenMath.Polytope.rowSection rowLinear)

end Polytope14Geometry
```

[PaperFacets.lean:7](polytope-proofs/PaperFacets.lean#L7)

```lean
namespace Polytope14Geometry

theorem codimension_one_faces :
    {F | Convex ℝ F ∧ IsExtreme ℝ P F ∧ Module.finrank ℝ (affineSpan ℝ F).direction = 13} =
      Set.range (OpenMath.Polytope.rowSection rowLinear)

end Polytope14Geometry
```

[OpenMath/Polytope/Polytope15GeometryCore.lean:279](polytope-proofs/OpenMath/Polytope/Polytope15GeometryCore.lean#L279)

```lean
namespace Polytope15Geometry
open Set

theorem irredundant (i : Fin 30) :
    ∃ y : Point, 1 < rowEval i y ∧ ∀ j ≠ i, rowEval j y ≤ 1

theorem geometry_facts :
    Bornology.IsBounded P ∧ e15 ∈ P.extremePoints ℝ ∧ -e15 ∈ P.extremePoints ℝ ∧
    (0 : Point) ∈ interior P ∧
    ∀ i, ∃ y : Point, 1 < rowEval i y ∧ ∀ j ≠ i, rowEval j y ≤ 1

theorem all_facets :
    {F | OpenMath.Polytope.IsFacet P F} = Set.range (OpenMath.Polytope.rowSection rowLinear)

end Polytope15Geometry
```

[PaperFacets.lean:34](polytope-proofs/PaperFacets.lean#L34)

```lean
namespace Polytope15Geometry

theorem codimension_one_faces :
    {F | Convex ℝ F ∧ IsExtreme ℝ P F ∧ Module.finrank ℝ (affineSpan ℝ F).direction = 14} =
      Set.range (OpenMath.Polytope.rowSection rowLinear)

end Polytope15Geometry
```

## Local definitions in dependency order

The two coordinate lists and both integer matrices appear in full. The source excerpts retain the namespace, relevant local variables, and declaration bodies, including the constructors of the facet walk. For a named proof used as a subtype membership witness, the excerpt gives its exact type. Constructor fields, projections, and instances produced by `deriving` belong to their displayed structures. All remaining mathematical notation in the statements comes from Lean or Mathlib.

### The five-dimensional hulls

The first four entries in a row are the horizontal coordinates. The Boolean field chooses the last coordinate, +1 or −1. The positive divisor is 1 for the 19-point list and 10,000 for the 20-point list. The indexes of the height coordinate and all coordinate inputs begin at zero.

[Frames.lean:3](polytope-proofs/Frames.lean#L3)

```lean
namespace HirschPrism

structure Vec where
  x : Int
  y : Int
  z : Int
  w : Int
  deriving DecidableEq, Inhabited

structure Point where
  vec : Vec
  upper : Bool
  deriving Inhabited

abbrev Points := List Point

end HirschPrism
```

[RealHull.lean:49](polytope-proofs/RealHull.lean#L49) · [FaceGeometry.lean:51](polytope-proofs/FaceGeometry.lean#L51) · [Certificate.lean:13](polytope-proofs/Certificate.lean#L13) · [Complete.lean:8](polytope-proofs/Complete.lean#L8) · [Ridge.lean:71](polytope-proofs/Ridge.lean#L71) · [GeoWalk.lean:42](polytope-proofs/GeoWalk.lean#L42)

```lean
namespace HirschPrism
open Set

abbrev R5 := Fin 5 → ℝ

def intCoord (p : Point) : Fin 5 → ℤ :=
  ![p.vec.x, p.vec.y, p.vec.z, p.vec.w, if p.upper then 1 else -1]

def divisor (r : ℝ) (k : Fin 5) : ℝ := if k = 4 then 1 else r

noncomputable def realPoint (r : ℝ) (p : Point) (k : Fin 5) : ℝ :=
  (intCoord p k : ℝ) / divisor r k

def planeFace (Q : Set R5) (f : R5 →ₗ[ℝ] ℝ) (c : ℝ) := Q ∩ {x | f x = c}

noncomputable def heightMap : R5 →ₗ[ℝ] ℝ := LinearMap.proj 4

def Facet (Q F : Set R5) : Prop :=
  ∃ (f : R5 →ₗ[ℝ] ℝ) (c : ℝ), (∀ x ∈ Q, f x ≤ c) ∧ F = planeFace Q f c ∧
    Module.finrank ℝ (vectorSpan ℝ F) = 4

def Ridge (F G : Set R5) := F ≠ G ∧ Module.finrank ℝ (vectorSpan ℝ (F ∩ G)) = 3

inductive FaceWalk (Q : Set R5) : Set R5 → Set R5 → Nat → Prop
  | nil (f : Facet Q F) : FaceWalk Q F F 0
  | step (path : FaceWalk Q F G k) (face : Facet Q H) (inter : Ridge G H) : FaceWalk Q F H (k+1)

end HirschPrism
```

[Enumerate19.lean:6](polytope-proofs/Enumerate19.lean#L6)

```lean
namespace HirschPrism.Example19
open HirschPrism

def pts : Points := [
  ⟨⟨-156, 1288, -605, -748⟩, true⟩,
  ⟨⟨407, 1452, -108, -1278⟩, true⟩,
  ⟨⟨74, 798, 658, -163⟩, true⟩,
  ⟨⟨1898, 1293, -3680, -579⟩, true⟩,
  ⟨⟨-1423, 1937, 4626, -542⟩, true⟩,
  ⟨⟨-1059, 522, 4423, -320⟩, true⟩,
  ⟨⟨-1415, -2203, 846, 1113⟩, true⟩,
  ⟨⟨671, 1074, -1346, -142⟩, true⟩,
  ⟨⟨611, 994, -2039, -539⟩, true⟩,
  ⟨⟨2112, 1757, -3953, -653⟩, true⟩,
  ⟨⟨1002, 1372, 2057, -1475⟩, false⟩,
  ⟨⟨2443, -1097, 1923, -1732⟩, false⟩,
  ⟨⟨-1859, -313, -735, 1526⟩, false⟩,
  ⟨⟨2792, -674, 2264, -2166⟩, false⟩,
  ⟨⟨-1485, -2135, -1436, 1934⟩, false⟩,
  ⟨⟨-902, -2261, -1591, 1698⟩, false⟩,
  ⟨⟨-2103, 2499, 450, 690⟩, false⟩,
  ⟨⟨-1301, -2765, -1440, 2000⟩, false⟩,
  ⟨⟨-139, -2650, -424, 993⟩, false⟩
]

end HirschPrism.Example19
```

[Geo19.lean:8](polytope-proofs/Geo19.lean#L8) · [Upper19.lean:8](polytope-proofs/Upper19.lean#L8)

```lean
namespace HirschPrism.Example19
open HirschPrism Set

def rawPoint (i : Fin 19) := pts[i.val]!

noncomputable def point (i : Fin 19) := realPoint 1 (rawPoint i)

noncomputable def Q : Set R5 := convexHull ℝ (range point)

end HirschPrism.Example19
```

[Enumerate20.lean:6](polytope-proofs/Enumerate20.lean#L6)

```lean
namespace HirschPrism.Example20
open HirschPrism

def pts : Points := [
  ⟨⟨979, -1440, -14891, -300⟩, true⟩,
  ⟨⟨1408, 273, 2086, 3752⟩, true⟩,
  ⟨⟨1135, -868, -1412, -9556⟩, true⟩,
  ⟨⟨1295, 946, 1188, 3908⟩, true⟩,
  ⟨⟨-2031, 2182, 4820, -4924⟩, true⟩,
  ⟨⟨-42, 994, 9333, 3815⟩, true⟩,
  ⟨⟨622, -1858, -14509, 3417⟩, true⟩,
  ⟨⟨1520, -2906, -398, -8737⟩, true⟩,
  ⟨⟨1300, -188, -5112, 3770⟩, true⟩,
  ⟨⟨-3244, 1726, 11275, 1722⟩, true⟩,
  ⟨⟨-1550, 8880, 3191, 1859⟩, false⟩,
  ⟨⟨5152, -1393, -2658, -1260⟩, false⟩,
  ⟨⟨3457, -18411, 3472, -3512⟩, false⟩,
  ⟨⟨4275, 5609, -3511, -169⟩, false⟩,
  ⟨⟨-4434, 5371, 2437, 1982⟩, false⟩,
  ⟨⟨-40, -11009, 398, -1532⟩, false⟩,
  ⟨⟨-3807, 9310, 5584, 2358⟩, false⟩,
  ⟨⟨-3561, -2062, -2527, 523⟩, false⟩,
  ⟨⟨-3556, -1855, -2623, 351⟩, false⟩,
  ⟨⟨4161, 5445, -3645, -634⟩, false⟩
]

end HirschPrism.Example20
```

[Geo20.lean:8](polytope-proofs/Geo20.lean#L8) · [Upper20.lean:8](polytope-proofs/Upper20.lean#L8)

```lean
namespace HirschPrism.Example20
open HirschPrism Set

def rawPoint (i : Fin 20) := pts[i.val]!

noncomputable def point (i : Fin 20) := realPoint 10000 (rawPoint i)

noncomputable def Q : Set R5 := convexHull ℝ (range point)

end HirschPrism.Example20
```

### Row sections and graph distance

The polytope graph has the extreme points as its vertices. Two distinct vertices are adjacent if their closed segment is an extreme subset. The distance of an unordered pair is independent of the order of the two vertices.

[OpenMath/Polytope/Facets.lean:16](polytope-proofs/OpenMath/Polytope/Facets.lean#L16)

```lean
namespace OpenMath.Polytope
open Set Filter
open scoped Topology
variable {E I : Type*} [AddCommGroup E] [Module ℝ E]

def IsFacet (P F : Set E) : Prop :=
  Convex ℝ F ∧ IsExtreme ℝ P F ∧ F ≠ P ∧
    ∀ G, Convex ℝ G → IsExtreme ℝ P G → G ≠ P → F ⊆ G → G = F

end OpenMath.Polytope
```

[OpenMath/Polytope/Facets.lean:22](polytope-proofs/OpenMath/Polytope/Facets.lean#L22)

```lean
namespace OpenMath.Polytope
open Set Filter
open scoped Topology
variable {E I : Type*} [AddCommGroup E] [Module ℝ E]
variable (A : I → E →ₗ[ℝ] ℝ)

def halfspaces : Set E := {x | ∀ i, A i x ≤ 1}

def rowSection (i : I) : Set E := {x ∈ halfspaces A | A i x = 1}

end OpenMath.Polytope
```

[GeoEdges.lean:7](polytope-proofs/GeoEdges.lean#L7)

```lean
namespace GeoTable
open Set

def graph {E : Type*} [AddCommGroup E] [Module ℝ E] (P : Set E) :
    SimpleGraph ↥(P.extremePoints ℝ) where
  Adj a b := (a:E) ≠ (b:E) ∧ IsExtreme ℝ P (segment ℝ (a:E) (b:E))
  symm := ⟨by
    intro a b h
    exact ⟨h.1.symm, segment_symm ℝ (a:E) (b:E) ▸ h.2⟩⟩
  loopless := ⟨fun _ h => h.1 rfl⟩

end GeoTable
```

[GeoDiameter.lean:31](polytope-proofs/GeoDiameter.lean#L31)

```lean
namespace GeoTable
open Set
open scoped Sym2
variable {X : Type*} (G : SimpleGraph X)

noncomputable def pairDistance : Sym2 X → Nat :=
  Sym2.lift ⟨G.dist, fun _ _ => SimpleGraph.dist_comm⟩

def farthestPairs : Set (Sym2 X) := {p | pairDistance G p = G.diam}

end GeoTable
```

### The fourteen-dimensional matrix and conclusions

The set `P` is the intersection of all 28 inequalities. In the statement about the second maximizing pair, `r.val + 1` converts the matrix row to the paper’s one-based numbering.

[OpenMath/Polytope/Polytope14GeometryCore.lean:15](polytope-proofs/OpenMath/Polytope/Polytope14GeometryCore.lean#L15)

```lean
namespace Polytope14Geometry
open Set

abbrev Point := Fin 14 → ℝ

def rows : Array (Array Int) := #[
  #[-156, 1288, -605, -748, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1],
  #[407, 1452, -108, -1278, 0, 0, 0, 0, 0, 0, 1, 0, 0, 1],
  #[74, 798, 658, -163, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1],
  #[1898, 1293, -3680, -579, 0, 0, 0, 0, 0, -512, 0, 0, 0, 1],
  #[-1423, 1937, 4626, -542, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1],
  #[-1059, 522, 4423, -320, 0, 0, 1, 0, 0, 0, 0, 0, 0, 1],
  #[-1415, -2203, 846, 1113, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1],
  #[671, 1074, -1346, -142, 0, 0, 0, 0, 0, 0, 0, -4096, 0, 1],
  #[611, 994, -2039, -539, 0, 0, 0, -4096, 0, 0, 0, 0, 0, 1],
  #[2112, 1757, -3953, -653, 0, -4096, 0, 0, 0, 0, 0, 0, 0, 1],
  #[1002, 1372, 2057, -1475, 0, 0, 0, 0, 0, 0, 0, 1, 0, -1],
  #[2443, -1097, 1923, -1732, 0, 0, -512, 0, 0, 0, 0, 0, 0, -1],
  #[-1859, -313, -735, 1526, 0, 0, 0, 1, 0, 0, 0, 0, 0, -1],
  #[2792, -674, 2264, -2166, 0, 0, 0, 0, 0, 0, -64, 0, 0, -1],
  #[-1485, -2135, -1436, 1934, 0, 1, 0, 0, 0, 0, 0, 0, 0, -1],
  #[-902, -2261, -1591, 1698, 0, 0, 0, 0, 0, 0, 0, 0, -4096, -1],
  #[-2103, 2499, 450, 690, 0, 0, 0, 0, -512, 0, 0, 0, 0, -1],
  #[-1301, -2765, -1440, 2000, -64, 0, 0, 0, 0, 0, 0, 0, 0, -1],
  #[-139, -2650, -424, 993, 0, 0, 0, 0, 0, 1, 0, 0, 0, -1],
  #[-1301, -2765, -1440, 2000, 64, 0, 0, 0, 0, 0, 0, 0, 0, -1],
  #[2112, 1757, -3953, -653, 0, 4096, 0, 0, 0, 0, 0, 0, 0, 1],
  #[2443, -1097, 1923, -1732, 0, 0, 512, 0, 0, 0, 0, 0, 0, -1],
  #[611, 994, -2039, -539, 0, 0, 0, 4096, 0, 0, 0, 0, 0, 1],
  #[-2103, 2499, 450, 690, 0, 0, 0, 0, 512, 0, 0, 0, 0, -1],
  #[1898, 1293, -3680, -579, 0, 0, 0, 0, 0, 512, 0, 0, 0, 1],
  #[2792, -674, 2264, -2166, 0, 0, 0, 0, 0, 0, 64, 0, 0, -1],
  #[671, 1074, -1346, -142, 0, 0, 0, 0, 0, 0, 0, 4096, 0, 1],
  #[-902, -2261, -1591, 1698, 0, 0, 0, 0, 0, 0, 0, 0, 4096, -1]
]

def entry (i : Fin 28) (k : Fin 14) : ℤ := (rows[i.val]!)[k.val]!

noncomputable def rowEval (i : Fin 28) (y : Point) : ℝ := ∑ k, (entry i k : ℝ) * y k

def P : Set Point := {y | ∀ i, rowEval i y ≤ 1}

noncomputable def rowLinear (i : Fin 28) : Point →ₗ[ℝ] ℝ where
  toFun := rowEval i
  map_add' x y := by simp [rowEval, mul_add, Finset.sum_add_distrib]
  map_smul' a x := by
    simp [rowEval, Finset.mul_sum, mul_left_comm]

noncomputable def e14 : Point := Pi.single 13 1

theorem e14_extreme : e14 ∈ P.extremePoints ℝ

theorem neg_e14_extreme : -e14 ∈ P.extremePoints ℝ

end Polytope14Geometry
```

[Paper14Core.lean:11](polytope-proofs/Paper14Core.lean#L11)

```lean
namespace Hirsch14
open Polytope14Geometry Set
open OpenMath.Polytope (IsFacet)

def Edge (x y : Point) : Prop := x ≠ y ∧ IsExtreme ℝ P (segment ℝ x y)

def Walk (x y : Point) (w : List Point) : Prop := w.head? = some x ∧ w.getLast? = some y ∧ w.IsChain Edge

structure Conclusion : Prop where
  bounded : Bornology.IsBounded P
  convex_hull_of_finite_points : ∃ s : Finset Point, P = convexHull ℝ (s : Set Point)
  dimension : Module.finrank ℝ (affineSpan ℝ P).direction = 14
  facets : {F | Convex ℝ F ∧ IsExtreme ℝ P F ∧ Module.finrank ℝ (affineSpan ℝ F).direction = 13}.ncard = 28
  vertices : (P.extremePoints ℝ).ncard = 27968
  simple : ∀ x ∈ P.extremePoints ℝ, {F | Convex ℝ F ∧ IsExtreme ℝ P F ∧
      Module.finrank ℝ (affineSpan ℝ F).direction = 13 ∧ x ∈ F}.ncard = 14
  edges : (GeoTable.graph P).edgeSet.ncard = 195776
  top_extreme : e14 ∈ P.extremePoints ℝ
  bottom_extreme : -e14 ∈ P.extremePoints ℝ
  lower : ∀ w, Walk e14 (-e14) w → 15 ≤ w.length-1
  upper : ∃ w, Walk e14 (-e14) w ∧ w.length-1 = 15

end Hirsch14
```

[Diam14Core.lean:14](polytope-proofs/Diam14Core.lean#L14)

```lean
namespace Hirsch14
open Set
open scoped Sym2
open Polytope14Geometry

def secondRows : List Nat := [1,2,3,4,5,6,7,8,12,16,21,23,25,27]

structure DiameterConclusion : Prop where
  diameter : (GeoTable.graph P).diam = 15
  count : (GeoTable.farthestPairs (GeoTable.graph P)).ncard = 2
  pairs : ∃ x y : P.extremePoints ℝ,
      (∀ r : Fin 28, rowEval r x = 1 ↔ r.val + 1 ∈ secondRows) ∧
      (∀ r : Fin 28, rowEval r y = 1 ↔ r.val + 1 ∉ secondRows) ∧
      GeoTable.farthestPairs (GeoTable.graph P) = {s(⟨e14,e14_extreme⟩, ⟨-e14,neg_e14_extreme⟩), s(x,y)}

end Hirsch14
```

### The fifteen-dimensional matrix and conclusions

The set `P` is the intersection of all 30 inequalities. The single element in the final set of unordered pairs is the pair of poles.

[OpenMath/Polytope/Polytope15GeometryCore.lean:15](polytope-proofs/OpenMath/Polytope/Polytope15GeometryCore.lean#L15)

```lean
namespace Polytope15Geometry
open Set

abbrev Point := Fin 15 → ℝ

def rows : Array (Array Int) := #[
  #[1841, -1078, -13083, 2524, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 1],
  #[2270, 635, 3894, 6576, 0, 0, 0, -4096, 0, 0, 0, 0, 0, 0, 1],
  #[1997, -506, 396, -6732, 0, 0, 0, 0, 0, 0, 0, -4096, 0, 0, 1],
  #[2157, 1308, 2996, 6732, 0, -4096, 0, 0, 0, 0, 0, 0, 0, 0, 1],
  #[-1169, 2544, 6628, -2100, 0, 0, 0, 0, 0, 0, 0, 0, 0, -4096, 1],
  #[820, 1356, 11141, 6639, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 1],
  #[1484, -1496, -12701, 6241, 0, 0, 0, 0, 0, -256, 0, 0, 0, 0, 1],
  #[2382, -2544, 1410, -5913, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1],
  #[2162, 174, -3304, 6594, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1],
  #[-2382, 2088, 13083, 4546, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1],
  #[-1909, 13431, 2222, 2436, 0, 0, 0, 0, 0, 0, -256, 0, 0, 0, -1],
  #[4793, 3158, -3627, -683, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, -1],
  #[3098, -13860, 2503, -2935, 0, 0, 0, 0, -256, 0, 0, 0, 0, 0, -1],
  #[3916, 10160, -4480, 408, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, -1],
  #[-4793, 9922, 1468, 2559, 0, 0, 0, 0, 0, 0, 0, 0, -256, 0, -1],
  #[-399, -6458, -571, -955, -4096, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1],
  #[-4166, 13861, 4615, 2935, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, -1],
  #[-3920, 2489, -3496, 1100, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, -1],
  #[-3915, 2696, -3592, 928, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, -1],
  #[3802, 9996, -4614, -57, 0, 0, -256, 0, 0, 0, 0, 0, 0, 0, -1],
  #[-399, -6458, -571, -955, 4096, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1],
  #[2157, 1308, 2996, 6732, 0, 4096, 0, 0, 0, 0, 0, 0, 0, 0, 1],
  #[3802, 9996, -4614, -57, 0, 0, 256, 0, 0, 0, 0, 0, 0, 0, -1],
  #[2270, 635, 3894, 6576, 0, 0, 0, 4096, 0, 0, 0, 0, 0, 0, 1],
  #[3098, -13860, 2503, -2935, 0, 0, 0, 0, 256, 0, 0, 0, 0, 0, -1],
  #[1484, -1496, -12701, 6241, 0, 0, 0, 0, 0, 256, 0, 0, 0, 0, 1],
  #[-1909, 13431, 2222, 2436, 0, 0, 0, 0, 0, 0, 256, 0, 0, 0, -1],
  #[1997, -506, 396, -6732, 0, 0, 0, 0, 0, 0, 0, 4096, 0, 0, 1],
  #[-4793, 9922, 1468, 2559, 0, 0, 0, 0, 0, 0, 0, 0, 256, 0, -1],
  #[-1169, 2544, 6628, -2100, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4096, 1]
]

def entry (i : Fin 30) (k : Fin 15) : ℤ := (rows[i.val]!)[k.val]!

noncomputable def rowEval (i : Fin 30) (y : Point) : ℝ := ∑ k, (entry i k : ℝ) * y k

def P : Set Point := {y | ∀ i, rowEval i y ≤ 1}

noncomputable def rowLinear (i : Fin 30) : Point →ₗ[ℝ] ℝ where
  toFun := rowEval i
  map_add' x y := by simp [rowEval, mul_add, Finset.sum_add_distrib]
  map_smul' a x := by
    simp [rowEval, Finset.mul_sum, mul_left_comm]

noncomputable def e15 : Point := Pi.single 14 1

theorem e15_extreme : e15 ∈ P.extremePoints ℝ

theorem neg_e15_extreme : -e15 ∈ P.extremePoints ℝ

end Polytope15Geometry
```

[Paper15Core.lean:11](polytope-proofs/Paper15Core.lean#L11)

```lean
namespace Hirsch15
open Polytope15Geometry Set
open OpenMath.Polytope (IsFacet)

def Edge (x y : Point) : Prop := x ≠ y ∧ IsExtreme ℝ P (segment ℝ x y)

def Walk (x y : Point) (w : List Point) : Prop := w.head? = some x ∧ w.getLast? = some y ∧ w.IsChain Edge

structure Conclusion : Prop where
  bounded : Bornology.IsBounded P
  convex_hull_of_finite_points : ∃ s : Finset Point, P = convexHull ℝ (s : Set Point)
  dimension : Module.finrank ℝ (affineSpan ℝ P).direction = 15
  facets : {F | Convex ℝ F ∧ IsExtreme ℝ P F ∧ Module.finrank ℝ (affineSpan ℝ F).direction = 14}.ncard = 30
  vertices : (P.extremePoints ℝ).ncard = 49056
  simple : ∀ x ∈ P.extremePoints ℝ, {F | Convex ℝ F ∧ IsExtreme ℝ P F ∧
      Module.finrank ℝ (affineSpan ℝ F).direction = 14 ∧ x ∈ F}.ncard = 15
  edges : (GeoTable.graph P).edgeSet.ncard = 367920
  top_extreme : e15 ∈ P.extremePoints ℝ
  bottom_extreme : -e15 ∈ P.extremePoints ℝ
  lower : ∀ w, Walk e15 (-e15) w → 16 ≤ w.length-1
  upper : ∃ w, Walk e15 (-e15) w ∧ w.length-1 = 16

end Hirsch15
```

[Diam15Core.lean:14](polytope-proofs/Diam15Core.lean#L14)

```lean
namespace Hirsch15
open Set
open scoped Sym2
open Polytope15Geometry

structure DiameterConclusion : Prop where
  diameter : (GeoTable.graph P).diam = 16
  count : (GeoTable.farthestPairs (GeoTable.graph P)).ncard = 1
  pairs : GeoTable.farthestPairs (GeoTable.graph P) = {s(⟨e15,e15_extreme⟩, ⟨-e15,neg_e15_extreme⟩)}

end Hirsch15
```
