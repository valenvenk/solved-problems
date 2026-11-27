# The Lean files

Two files in plain Lean 4 (version 4.36.0, file `lean-toolchain`). They use
no Mathlib and no Lake project.

```bash
lean Prismatoid20.lean
lean Polytope15.lean
```

Each file prints the axioms of its theorems at the end (`#print axioms`).

| File | Wall time | Memory | Machine |
| :--- | :--- | :--- | :--- |
| `Prismatoid20.lean` | 180 s | 0.4 GB | one core (aarch64) |
| `Polytope15.lean` | 91 minutes (6.7 hours of CPU time) | 5.4 GB | 8 cores (aarch64) |

**Mark: 🟡. Lean proves a stated part of the claims.** Each file proves a
computation about finite data with its own definitions. The step from these
definitions to the convex polytopes is not in Lean; see the last section.

## The data are the certificates

Run these from the folder above this one:

```bash
python3 -B lean/check_pts.py           # the 20 points in Prismatoid20.lean = certs/prismatoid20.txt times 10^4
python3 -B lean/check_polytope15.py    # the 30 rows and the weights in Polytope15.lean = certs/codex_polytope15_facets.txt
```

Each prints a line that starts with `OK` and exits with code 0.

## `Prismatoid20.lean`

Definitions in the file: a facet is the set of points on a hyperplane
through five affinely independent points that has all 20 points on one
side. Two facets are adjacent if they have at least four points in common.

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

The second definition (adjacency) is the ridge relation only because every
lateral facet is a simplex, which the file proves, and because the two bases
have no point in common.

## `Polytope15.lean`

Definitions in the file:

- A vertex is a set B of 15 rows with independent normals such that the
  point y with p_i . y = 1 for i in B satisfies p_i . y < 1 for the other
  15 rows (`isVertex`).
- Two vertices are adjacent if one arises from the other by the exchange of
  one row (`exch`). For sets of 15 rows this is the same as 14 common rows.
- A walk is a list of vertices in which consecutive ones are adjacent
  (`IsWalk`).

| Theorem | Statement | Proof |
| :--- | :--- | :--- |
| `top_is_vertex`, `bottom_is_vertex` | the rows with last coordinate +1, and those with -1, are vertices | `decide +kernel` |
| `top_point`, `bottom_point` | their points are e_15 and -e_15 | `decide +kernel` |
| `bounded` | the 30 positive weights of the certificate give sum w_i p_i = 0 | `decide +kernel` |
| `distance_at_most_16`, `walk_is_walk` | a walk of 16 steps joins the two | `decide +kernel` |
| `closure_check_ok` | the layers of a breadth-first search contain the top set in layer 0 and the bottom set in no layer up to 15; every exchange of a set of layer k <= 14 that is a vertex lies in a layer up to k + 1 | `native_decide` (about 11 million vertex tests) |
| `every_walk_has_16_steps` | every walk from the top set to the bottom set has at least 16 steps | from `closure_check_ok`, by induction on the walk, without computation |
| `distance_is_16` | the two sets are vertices, a walk of 16 steps joins them, and every walk between them has at least 16 steps | combines the lines above |
| `search_facts` | the search finds 49,056 sets in 17 layers, each set is a vertex, and the bottom set is alone in layer 16 | `native_decide` |

Axioms of `distance_is_16`: the three standard axioms and one compiler
axiom, `closure_check_ok._native.native_decide.ax_1_1`. `search_facts` has a
`native_decide` axiom of its own. All other theorems use the three standard
axioms only.

## What is not proved in Lean

- That the sets of the first file are the facets of the convex hull of the
  20 points, and that scaling four coordinates by 10^4 does not change the
  faces.
- That the vertices and exchanges of the second file are the vertices and
  edges of the polytope { y : p_i . y <= 1 for all i }, that the positive
  dependence makes it bounded, and that the 30 inequalities are its facets.
- That the 49,056 sets are all the vertices. The distance claim does not
  need this.
- Santos's strong d-step theorem and the construction of the polytope from
  the prismatoid. The second file is about the 30 inequalities only.

These steps are standard polytope theory or published theorems. The paper
gives the arguments, and the exact Python checkers in `../verify/` check the
same facts with other methods. Comments in the two Lean files name files of
the working repository of the project (`STATEMENT.md`, `JOBS.md`,
`AGENTS.md`); those files are not part of this repository.
