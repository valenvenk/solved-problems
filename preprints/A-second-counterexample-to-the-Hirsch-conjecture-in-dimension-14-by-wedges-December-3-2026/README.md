# A second counterexample to the Hirsch conjecture in dimension 14, by wedges

Valen Venkatesh · 3 December 2026

[Certificates](certs/) · [Exact checkers](verify/)

This folder has no paper. It has two statements, the certificate and the
programs that check it in exact arithmetic.

**This is not a new dimension.** The first counterexample in dimension 14
of this collection is in the folder
[A counterexample to the Hirsch conjecture in dimension 14](../A-counterexample-to-the-Hirsch-conjecture-in-dimension-14-November-28-2026/).
It comes from one-point suspensions of a prismatoid (Santos's
construction). The polytope here has the same dimension and the same number
of facets. It is a different polytope, and it comes from the older
construction of Klee and Walkup: wedges of a polytope in which two vertices
have no non-revisiting path.

## Definitions

A d-polytope is *simple* if every vertex lies on exactly d facets. A path
in its graph is *non-revisiting* if it never returns to a facet that it has
left. The *Hirsch bound* for a d-polytope with n facets is n - d. The
*wedge* of a polytope {x : a_i . x <= 1} over its facet f has one more
coordinate t with 0 <= t <= 1 - a_f . x.

## What is claimed, and the evidence

| Claim | Evidence |
| :--- | :--- |
| **S1.** Let Q be the convex hull of the 19 rational points of [`certs/zero19.json`](certs/zero19.json) and P the polar of Q about its centroid. Q is a simplicial 5-polytope with 19 vertices and 212 facets. So P is a simple 5-polytope with 19 facets and 212 vertices. The vertices u and v of P that correspond to the facets {0, 3, 5, 6, 7} and {13, 14, 16, 17, 18} of Q share no facet of P, and no non-revisiting path of P joins u and v. | `verify/verify_nonrevisiting.py` tests each of the 11,628 five-subsets of the points as a supporting plane (212 facets, 530 ridges, each ridge in two facets). It then explores every state (current facet, set of labels seen) of a non-revisiting walk from the first facet: 2,872 states, none at the second facet. |
| **S2.** Let W be the polytope obtained from P by nine wedges, one over each facet of P that contains neither u nor v (the labels 1, 2, 4, 8, 9, 10, 11, 12, 15). W is a simple polytope of dimension 14 with 28 facets and 25,472 vertices, and two of its vertices are 15 edges apart. The Hirsch bound is 14. | `verify/verify_wedges.py` builds the 28 inequalities from the 19 points, enumerates the vertices from the inequalities alone by exact pivots and measures the distance by breadth-first search. `verify/verify_polytope15.py`, which shares no code with the first two programs, accepts the polar of W ([`certs/polar14_exact.txt`](certs/polar14_exact.txt)): 28 vertices, two parallel simplex bases, 25,472 facets, width 15. |

The checkers measure the distance. They do not use the theorem of Klee and
Walkup that the wedges of a polytope without a non-revisiting path violate
the Hirsch bound.

What is not claimed:

- No new dimension (see above).
- No priority for S1. A literature search of 3 December 2026 found no
  earlier bounded simple 5-polytope with two vertices without a
  non-revisiting path. The search was not exhaustive, and earlier work may
  have been missed.
- There is no Lean proof in this folder.

Where the points come from: a computer search started from a 5-prismatoid
of width 6 with 19 vertices, moved its points so that both bases split into
simplices, marked one simplex of each base, and then changed the hull
step by step until no non-revisiting path was left between the two marks.

Sources. The construction by wedges and its relation to non-revisiting
paths: V. Klee and D. W. Walkup, *The d-step conjecture for polyhedra of
dimension d < 6*, Acta Mathematica 117 (1967), 53–78; E. D. Kim and F. Santos,
*An update on the Hirsch conjecture*, arXiv:0907.1186, Theorem 3.4.

## Statement of provenance

The [top page of this repository](../../README.md#how-the-results-were-produced)
says how the results of the collection were produced. The certificate and
the checkers of this folder were first published on 3 December 2026
(Pacific time), in the commit that added the folder.

This is an unrefereed result.

Files:

| Path | Content |
| :--- | :--- |
| [`certs/zero19.json`](certs/zero19.json) | The 19 points (exact rationals) and the two marked facets, `start` and `target`. The checkers read these three fields only. |
| [`certs/polar14_exact.txt`](certs/polar14_exact.txt) | The polar of W: 28 points in dimension 14 (exact rationals) |
| [`certs/control_with_path.json`](certs/control_with_path.json), [`certs/control_bare_decimal.json`](certs/control_bare_decimal.json) | Two negative controls. The checker must reject both. |
| [`verify/`](verify/) | The exact checkers |

## Check it

Run these commands from this folder. The checkers need Python 3.10 or newer
and the standard library; they use exact integer and rational arithmetic.
The first two take seconds, the third takes about one minute.

```bash
python3 -B verify/verify_nonrevisiting.py certs/zero19.json --expect-facets 212 --expect-ridges 530 --expect-states 2872
python3 -B verify/verify_wedges.py certs/zero19.json --wedge 1,2,4,8,9,10,11,12,15 --expect-vertices 25472 --expect-distance 15
python3 -B verify/verify_polytope15.py certs/polar14_exact.txt --dimension 14
```

Each must end with exit code 0 and a line that starts with `ACCEPT`:

- `ACCEPT 19 points, 212 simplex facets, 530 ridges`, then the two facets and the number of states
- `ACCEPT dimension 14, 28 facets, two vertices at distance 15 > 14`
- `ACCEPT dimension 14, 28 vertices, 25472 facets, width 15`

Negative controls. Each of these must end with exit code 1:

```bash
python3 -B verify/verify_nonrevisiting.py certs/control_with_path.json
python3 -B verify/verify_nonrevisiting.py certs/control_bare_decimal.json
python3 -B verify/verify_wedges.py certs/zero19.json --wedge 1,2,4,8,9,10,11,12
```

The first control has the same points with another second facet, and a
non-revisiting path ends there. The second has a coordinate written as a
bare decimal number, which the strict reader refuses. The third makes only
eight wedges: the distance is 14 and the bound is 14.

## How to cite

```bibtex
@misc{Venkatesh:Hirsch-dimension-14-wedges,
  author = {Venkatesh, Valen},
  title = {{A second counterexample to the Hirsch conjecture in dimension 14, by wedges}},
  year = {2026},
  month = dec,
  note = {Produced with the AI systems Claude Fable 5.2 (Anthropic) and GPT-6.2 Astra (OpenAI)},
  howpublished = {\url{https://github.com/valenvenk/solved-problems}}
}
```
