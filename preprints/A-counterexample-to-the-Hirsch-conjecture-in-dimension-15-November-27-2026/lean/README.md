# The Lean files

Lean 4.36.0 (file `lean-toolchain`). This folder is a small Lake project
with Mathlib (`lakefile.toml`, `lake-manifest.json`) for the proof about the
polytope. It also holds two plain Lean files that need no Mathlib.

```bash
lake exe cache get                       # fetch the compiled Mathlib
lake build OpenMath                      # the general lemmas
lake env lean ./Polytope15Geometry.lean  # the theorem about the polytope
lean Prismatoid20.lean
lean Polytope15.lean
```

The three example files print the axioms of their main theorems (`#print axioms`).
The times below are for checking each file with its dependencies installed.

| File | Wall time | Memory | Machine |
| :--- | :--- | :--- | :--- |
| `OpenMath/Polytope/VertexEdge.lean` | 4.8 s | 2.65 GB | 2 Lean threads (x86-64) |
| `Polytope15Geometry.lean` | 120.2 s | 3.70 GB | 2 Lean threads (x86-64) |
| `Prismatoid20.lean` | 180 s | 376 MiB | one core (aarch64) |
| `Polytope15.lean` | 91 minutes (6.7 hours of CPU time) | 5.4 GB | 2 cores for the first 14 minutes, then 8 (aarch64) |

**Marks.** 🟢 for the polytope: Lean proves the claim and trusts the Lean
compiler for one computed fact. 🟡 for the prismatoid: Lean proves a stated
part. The last section says what is not in Lean.

## `Polytope15Geometry.lean` and `OpenMath/Polytope/VertexEdge.lean`

The statement is about the set of real points itself:

```lean
abbrev Point := Fin 15 → ℝ
def entry (i : Fin 30) (k : Fin 15) : ℤ := (rows[i.val]!)[k.val]!
noncomputable def rowEval (i : Fin 30) (y : Point) : ℝ := ∑ k, (entry i k : ℝ) * y k
def P : Set Point := {y | ∀ i, rowEval i y ≤ 1}
noncomputable def e15 : Point := Pi.single 14 1

def Edge (u v : Point) : Prop := u ≠ v ∧ IsExtreme ℝ P (segment ℝ u v)
def WalkFromTo (u v : Point) (w : List Point) : Prop :=
  w.head? = some u ∧ w.getLast? = some v ∧ w.IsChain Edge

theorem polytope15 :
    Bornology.IsBounded P ∧
    e15 ∈ P.extremePoints ℝ ∧ -e15 ∈ P.extremePoints ℝ ∧
    (∀ w : List Point, WalkFromTo e15 (-e15) w → 16 ≤ w.length - 1) ∧
    (∃ w : List Point, WalkFromTo e15 (-e15) w ∧ w.length - 1 = 16) ∧
    (0 : Point) ∈ interior P ∧ affineSpan ℝ P = ⊤ ∧
    (∀ i : Fin 30, ∃ y : Point, 1 < rowEval i y ∧ ∀ j ≠ i, rowEval j y ≤ 1) ∧
    (P.extremePoints ℝ).ncard = 49056 ∧
    (∀ x ∈ P.extremePoints ℝ, {i : Fin 30 | rowEval i x = 1}.ncard = 15)
```

`rows` is the 30 by 15 integer matrix of the certificate. In words: P is
bounded; e_15 and -e_15 are extreme points; every walk along edges from
e_15 to -e_15 has at least 16 edges and one has exactly 16; 0 is an
interior point and P spans the whole space; no inequality is redundant; P
has exactly 49,056 extreme points; each of them satisfies exactly 15 of the
inequalities with equality.

How it is proved:

- `OpenMath/Polytope/VertexEdge.lean` gives the general lemmas. Take a
  nonempty finite list of points of a convex set in R^n. At each listed
  point, suppose n linear inequalities valid throughout the set are tight.
  For each of these inequalities, a listed neighbour relaxes it and keeps
  the other n - 1 tight. Then the listed points are extreme, the segments to the
  neighbours are edges, every edge at a listed point ends at one of its
  neighbours, and the convex set is the convex hull of the list. Axioms:
  `propext`, `Classical.choice`, `Quot.sound`.
- `Polytope15Geometry.lean` reads the 49,056 records from
  `Polytope15FiniteTable.txt` and `Polytope15FiniteIntegers.txt`, generated
  by `genPolytope15Finite.py`. For each point, `table_ok` checks a positive
  common denominator, evaluations against all 30 rows and a lookup that
  recovers the record from its tight rows. It checks which rows each of the
  15 neighbours relaxes and keeps, and that the layer increases by at most
  one per step. It also checks the pole coordinates, their layers 0 and 16,
  and adjacency along the specified 16-step path. One `native_decide`
  evaluates all these conditions.
- The kernel checks `geometry_facts` using only the three standard axioms.
  It gives boundedness, extremality of both poles, zero in the interior,
  and a witness for each of the 30 irredundancy claims.

Axioms of `polytope15`: the three standard axioms and
`table_ok._native.native_decide.ax_1_1`, the one fact that trusts the Lean
compiler.

## The data are the certificates

Run these from the folder above this one:

```bash
python3 -B lean/check_pts.py           # scale the first four coordinates of each certificate point by 10^4 and keep its height
python3 -B lean/check_polytope15.py    # the 30 rows and the weights in Polytope15.lean = certs/codex_polytope15_facets.txt
python3 -B lean/check_polytope15_geometry.py   # the 30 rows and the weights in both polytope files = the certificate
```

Each prints lines that start with `OK` and exits with code 0.

## `Prismatoid20.lean`

Definitions in the file: a facet is the set of points on a hyperplane
through five affinely independent points that has all 20 points on one
side. Two distinct facet masks are adjacent if they have at least four
points in common. The vertex test asks whether the masks containing a
point have only that point in common.

| Theorem | Statement | Proof |
| :--- | :--- | :--- |
| `base_sizes` | ten points at each height | `decide` |
| `facet_count` | there are 190 facets | `native_decide` |
| `bases_are_facets` | the two bases are facets | `native_decide` |
| `all_points_are_vertices` | all 20 points are vertices | `native_decide` |
| `lateral_facets_are_simplices` | every other facet has exactly five points | `native_decide` |
| `width_is_six` | the distance between the two bases is 6 | `native_decide` |

Axioms: the three standard axioms of Lean (`propext`, `Classical.choice`,
`Quot.sound`) and, for each of the five computed theorems, one axiom that
`native_decide` adds. That axiom says that the compiled program returned
`true`. So these five theorems trust the Lean compiler.

The geometric interpretation of adjacency uses the fact that the bases are
disjoint and each lateral facet is a simplex. Four common vertices of a
lateral facet span a ridge.

## `Polytope15.lean` (an earlier, second check of the distance)

This plain Lean file was written before `Polytope15Geometry.lean`. It proves
the distance 16 in a graph that the file defines itself, with another
certificate. Definitions in the file:

- The lowest 30 bits of a natural number encode a set B of rows.
  The vertex test accepts B when it contains 15 rows with independent normals and the
  point y with p_i . y = 1 for i in B satisfies p_i . y < 1 for the other
  15 rows (`isVertex`).
- Two masks are adjacent if one arises from the other by exchanging one
  row (`exch`). Higher bits stay zero along every walk from the top mask.
  For these vertex masks an exchange is equivalent to having 14 common rows.
- A walk is a list of vertices in which consecutive ones are adjacent
  (`IsWalk`).

| Theorem | Statement | Proof |
| :--- | :--- | :--- |
| `top_is_vertex`, `bottom_is_vertex` | the rows with last coordinate +1, and those with -1, are vertices | `decide +kernel` |
| `top_point`, `bottom_point` | their points are e_15 and -e_15 | `decide +kernel` |
| `bounded` | the 30 positive weights of the certificate give sum w_i p_i = 0 | `decide +kernel` |
| `distance_at_most_16`, `walk_is_walk` | a walk of 16 steps joins the two | deductions from kernel-checked walk data |
| `closure_check_ok` | the layers of a breadth-first search contain the top set in layer 0 and the bottom set in no layer up to 15; every exchange of a set of layer k <= 14 that is a vertex lies in a layer up to k + 1 | `native_decide` (about 11 million vertex tests) |
| `every_walk_has_16_steps` | every walk from the top set to the bottom set has at least 16 steps | from `closure_check_ok`, by induction on the walk, without computation |
| `distance_is_16` | the two sets are vertices, a walk of 16 steps joins them, and every walk between them has at least 16 steps | combines the lines above |
| `search_facts` | the search finds 49,056 sets in 17 layers, each set is a vertex, and the bottom set is alone in layer 16 | `native_decide` |

The lower bound `every_walk_has_16_steps` and the exact distance
`distance_is_16` use the three standard axioms and one compiler axiom,
`closure_check_ok._native.native_decide.ax_1_1`. The upper bound uses
only the standard axioms. The separate count `search_facts` has its own
`native_decide` axiom.

## What is not proved in Lean

- For the polytope: that an inequality that is not redundant defines a
  facet. The theorem says "30 inequalities, none redundant, full dimension"
  where the paper says "30 facets". For the Hirsch bound only "at most 30
  facets" is needed. Also not in Lean: the construction of the polytope
  from the prismatoid.
- For the prismatoid: that the masks represent the facets of the convex
  hull, that their adjacency represents a common ridge, that scaling four
  coordinates by 10^4 preserves the faces, and Santos's strong d-step theorem.
- `Polytope15.lean` alone does not prove that its vertices and exchanges
  are those of the polytope; `Polytope15Geometry.lean` proves the claim
  about the polytope without it.

The paper explains the geometric identifications and cites Santos's theorem.
The exact Python checkers in `../verify/` verify the explicit examples. Comments
in the Lean files name files of the working repository of the project
(`STATEMENT.md`, `JOBS.md`, `AGENTS.md`); those files are not part of this
repository.
