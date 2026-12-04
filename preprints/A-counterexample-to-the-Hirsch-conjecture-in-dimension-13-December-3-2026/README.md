# A counterexample to the Hirsch conjecture in dimension 13

Valen Venkatesh · 3 December 2026

[Certificates](certs/) · [Exact checkers](verify/)

This folder holds the certificates and the exact checkers of two results.
A short paper follows in a later commit.

- **Dimension 13.** The convex hull of the 18 integer points of
  [`certs/zero18.json`](certs/zero18.json) is a simplicial 5-polytope. Its
  polar is a simple 5-polytope with 18 facets and 198 vertices, in which two
  vertices share no facet and no non-revisiting path joins them. Eight
  wedges of it give a simple polytope of dimension 13 with 26 facets and
  11,968 vertices in which two vertices are 14 edges apart. The Hirsch
  bound is 13.
- **Dimension 14, a second example.** The same for the 19 rational points
  of [`certs/zero19.json`](certs/zero19.json): a simple 5-polytope with 19
  facets and 212 vertices, and nine wedges of it, a simple polytope of
  dimension 14 with 28 facets and 25,472 vertices in which two vertices are
  15 edges apart. The Hirsch bound is 14. These files were first published
  in commit
  [`d3bf6e2`](https://github.com/valenvenk/solved-problems/commit/d3bf6e2300d1523913979a5706bf6df345faa5f1)
  on 3 December 2026, in a folder of their own, which this folder replaces.

**This is not a solution of the Hirsch conjecture.** Santos disproved the
conjecture in 2010. These are smaller counterexamples. This is an
unrefereed result.

## Check it

Run these commands from this folder. The checkers need Python 3.10 or newer
and the standard library; they use exact integer and rational arithmetic.

```bash
python3 -B verify/verify_nonrevisiting.py certs/zero18.json --expect-facets 198 --expect-ridges 495 --expect-states 2412
python3 -B verify/verify_wedges.py certs/zero18.json --wedge 10,11,12,13,14,15,16,17 --expect-vertices 11968 --expect-distance 14
python3 -B verify/verify_nonrevisiting.py certs/zero19.json --expect-facets 212 --expect-ridges 530 --expect-states 2872
python3 -B verify/verify_wedges.py certs/zero19.json --wedge 1,2,4,8,9,10,11,12,15 --expect-vertices 25472 --expect-distance 15
```

Each must end with exit code 0 and a last line that starts with `ACCEPT`:

- `ACCEPT 18 points, 198 simplex facets, 495 ridges`, then the two facets and the number of states
- `ACCEPT dimension 13, 26 facets, two vertices at distance 14 > 13`
- `ACCEPT 19 points, 212 simplex facets, 530 ridges`, then the two facets and the number of states
- `ACCEPT dimension 14, 28 facets, two vertices at distance 15 > 14`
