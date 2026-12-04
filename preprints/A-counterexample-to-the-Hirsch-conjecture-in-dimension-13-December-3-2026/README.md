# A counterexample to the Hirsch conjecture in dimension 13

Valen Venkatesh · 3 December 2026

[Paper](paper.pdf) · [Certificates](certs/) · [Exact checkers](verify/)

We give a bounded counterexample to the Hirsch conjecture in dimension 13:
a simple polytope with 26 facets and 11,968 vertices in which two vertices
are 14 edges apart. It is the result of eight wedges of a simple 5-polytope
with 18 facets in which two vertices are joined by no non-revisiting path.
The polar of that 5-polytope is the convex hull of 18 integer points, which
the paper prints. The same construction, with nine wedges of a simple
5-polytope with 19 facets, gives a second counterexample in dimension 14.
Short programs check every claim in exact arithmetic. They measure the two
distances directly.

**This is not a solution of the Hirsch conjecture.** Santos disproved the
conjecture in 2010, in dimension 43. These are smaller counterexamples. The
paper is a short note: the statements, the construction, the two point
tables and the commands.

## Statement of provenance

The first page of the [paper](paper.pdf) has the statement of provenance.
The facts for this result are below. Each date is the date of a commit to
this repository, in Pacific time.

- **Dimension 14, by wedges.** The certificate and the checkers were first
  published in commit
  [`d3bf6e2`](https://github.com/valenvenk/solved-problems/commit/d3bf6e2300d1523913979a5706bf6df345faa5f1)
  on 3 December 2026, in a folder of their own. This folder replaces it.
- **Dimension 13.** The certificate and the checkers were first published
  in commit
  [`68a2f03`](https://github.com/valenvenk/solved-problems/commit/68a2f03ad1a0e722b3dc6bb83d99a9cd3609ebd2)
  on 3 December 2026. The paper followed in a later commit.
- **arXiv.** Not on arXiv.

This is an unrefereed proof.

## What is claimed, and the evidence

| Claim | Evidence |
| :--- | :--- |
| The convex hull of the 18 integer points of [`certs/zero18.json`](certs/zero18.json) (Table 1 of the paper) is a simplicial 5-polytope with 198 facets and 495 ridges. Its polar P is a simple 5-polytope with 18 facets and 198 vertices. The vertices u and v of P that correspond to the facets {0, 1, 2, 3, 4} and {5, 6, 7, 8, 9} share no facet, and no non-revisiting path of P joins them. | `verify/verify_nonrevisiting.py` tests each of the 8,568 five-subsets of the points as a supporting plane. It then explores every state (current facet, set of labels seen) of a non-revisiting walk from the first facet: 2,412 states, none at the second facet. |
| The eight wedges of P over the facets with the labels 10 to 17 give a simple polytope of dimension 13 with 26 facets, 11,968 vertices and 77,792 edges. Two of its vertices are 14 edges apart. The Hirsch bound is 13. | `verify/verify_wedges.py` builds the 26 inequalities from the 18 points, enumerates the vertices from the inequalities alone by exact pivots and measures the distance by breadth-first search. `verify/verify_polytope15.py`, which shares no code with it, finds the same distance on the polar ([`certs/polar13_exact.txt`](certs/polar13_exact.txt)). `verify/verify_inequalities.py` checks that [`certs/wedge13.json`](certs/wedge13.json) holds these inequalities. The program lrs lists 11,968 vertices and no ray for them ([`certs/polytope13.ine`](certs/polytope13.ine)). |
| The same for the 19 rational points of [`certs/zero19.json`](certs/zero19.json) (Table 2), with the facets {0, 3, 5, 6, 7} and {13, 14, 16, 17, 18}: 212 facets and 530 ridges, a simple 5-polytope with 19 facets and 212 vertices, and no non-revisiting path. | `verify/verify_nonrevisiting.py`: 11,628 five-subsets, 2,872 states. |
| The nine wedges over the facets with the labels 1, 2, 4, 8, 9, 10, 11, 12, 15 give a simple polytope of dimension 14 with 28 facets, 25,472 vertices and 178,304 edges. Two of its vertices are 15 edges apart. The Hirsch bound is 14. It is not the 14-dimensional polytope of the [paper on dimension 14](../A-counterexample-to-the-Hirsch-conjecture-in-dimension-14-November-28-2026/). | `verify/verify_wedges.py`, and `verify/verify_polytope15.py` on the polar ([`certs/polar14_exact.txt`](certs/polar14_exact.txt)). |

The checkers measure the distances. They do not use the theorem of Klee and
Walkup that wedges of a polytope without a non-revisiting path violate the
Hirsch bound.

What is not claimed:

- The paper states the distance between two vertices of each polytope, not
  its diameter.
- No 5-dimensional prismatoid of width 6 with 18 vertices is claimed. The
  18 points are not the vertices of a prismatoid.
- Nothing is claimed for 17 facets or for dimension 12.
- No priority is claimed for the two 5-polytopes. For dimension 13 itself:
  the searches named in the paper found no earlier counterexample in
  dimension 13 or below, and earlier work may have been missed.
- There is no Lean proof in this folder.

Files:

| Path | Content |
| :--- | :--- |
| [`paper.pdf`](paper.pdf) | The paper |
| [`certs/zero18.json`](certs/zero18.json), [`certs/zero19.json`](certs/zero19.json) | The two point sets and their two marked facets, `start` and `target`. The checkers read these three fields only. |
| [`certs/wedge13.json`](certs/wedge13.json), [`certs/polytope13.ine`](certs/polytope13.ine) | The 26 inequalities of the 13-polytope, as JSON and in the input format of lrs |
| [`certs/polar13_exact.txt`](certs/polar13_exact.txt), [`certs/polar14_exact.txt`](certs/polar14_exact.txt) | The polars of the two wedge polytopes as lists of points (exact rationals) |
| [`certs/control_with_path.json`](certs/control_with_path.json), [`certs/control_bare_decimal.json`](certs/control_bare_decimal.json) | Two negative controls. The checker must reject both. |
| [`verify/`](verify/) | The exact checkers |
| [`build/`](build/) | The LaTeX source and `make_tables.py`, which writes the two tables, the numbers and the command listing of the paper from the certificates |

## Check it

Run these commands from this folder. The checkers need Python 3.10 or newer
and the standard library; they use exact integer and rational arithmetic.
Each takes seconds, except the two runs of `verify_polytope15.py` (about one
minute each). The appendix of the paper has the same commands with the
lines that they print.

```bash
python3 -B verify/verify_nonrevisiting.py certs/zero18.json --expect-facets 198 --expect-ridges 495 --expect-states 2412
python3 -B verify/verify_wedges.py certs/zero18.json --wedge 10,11,12,13,14,15,16,17 --expect-vertices 11968 --expect-distance 14
python3 -B verify/verify_polytope15.py certs/polar13_exact.txt --control-width 14
python3 -B verify/verify_inequalities.py certs/wedge13.json --same-as certs/zero18.json --wedge 10,11,12,13,14,15,16,17 --expect-vertices 11968 --expect-distance 14
python3 -B verify/verify_nonrevisiting.py certs/zero19.json --expect-facets 212 --expect-ridges 530 --expect-states 2872
python3 -B verify/verify_wedges.py certs/zero19.json --wedge 1,2,4,8,9,10,11,12,15 --expect-vertices 25472 --expect-distance 15
python3 -B verify/verify_polytope15.py certs/polar14_exact.txt --dimension 14
```

Each must end with exit code 0. The last lines, in this order:

- `ACCEPT 18 points, 198 simplex facets, 495 ridges`, then the two facets and the number of states
- `ACCEPT dimension 13, 26 facets, two vertices at distance 14 > 13`
- `CONTROL dimension 13, 26 vertices, 11968 facets, width 14`
- `ACCEPT dimension 13, 26 facets, two vertices at distance 14 > 13`
- `ACCEPT 19 points, 212 simplex facets, 530 ridges`, then the two facets and the number of states
- `ACCEPT dimension 14, 28 facets, two vertices at distance 15 > 14`
- `ACCEPT dimension 14, 28 vertices, 25472 facets, width 15`

With lrs installed (software from outside this project):

```bash
lrs certs/polytope13.ine polytope13.ext
python3 -B verify/lrs_distance.py polytope13.ext certs/wedge13.json
```

The second command prints `lrs: 11968 vertices, 0 rays, 11968 bases`, then
the number of edges and the distance 14.

Negative controls. Each of these must end with exit code 1:

```bash
python3 -B verify/verify_wedges.py certs/zero18.json --wedge 10,11,12,13,14,15,16
python3 -B verify/verify_wedges.py certs/zero19.json --wedge 1,2,4,8,9,10,11,12
python3 -B verify/verify_nonrevisiting.py certs/control_with_path.json
python3 -B verify/verify_nonrevisiting.py certs/control_bare_decimal.json
```

The first two make one wedge fewer: the distance then equals the bound. The
third has the 19 points with another second facet, and a non-revisiting
path ends there. The fourth has a coordinate written as a bare decimal
number, which the strict reader refuses.

To write the tables, the numbers and the command listing of the paper again
from the certificates (about three minutes; `build/tables/` must stay
unchanged):

```bash
python3 -B build/make_tables.py
```

## Manuscript files

- [`build/main.tex`](build/main.tex), [`build/references.bib`](build/references.bib), [`build/public_commit.tex`](build/public_commit.tex)
- [`build/tables/`](build/tables/): written by `build/make_tables.py`

```sh
(
  set -e
  cd build
  pdflatex main.tex
  bibtex main
  pdflatex main.tex
  pdflatex main.tex
  cp main.pdf ../paper.pdf
)
```

## How to cite

```bibtex
@misc{Venkatesh:Hirsch-dimension-13,
  author = {Venkatesh, Valen},
  title = {{A counterexample to the Hirsch conjecture in dimension 13}},
  year = {2026},
  month = dec,
  note = {Produced with the AI systems Claude Fable 5.2 (Anthropic) and GPT-6.2 Astra (OpenAI); see the statement of provenance on the first page},
  howpublished = {\url{https://github.com/valenvenk/solved-problems}}
}
```
