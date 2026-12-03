# A counterexample to the Hirsch conjecture in dimension 14

Valen Venkatesh · 3 December 2026

[Paper](paper.pdf) · [Certificates](certs/) · [Exact checkers](verify/) · [Lean files and their scope](lean/README.md)

We give a bounded counterexample to the Hirsch conjecture in dimension 14: a
simple polytope with 28 facets whose graph has diameter 15. It is defined by
28 explicit inequalities with integer coefficients of absolute value at most
4,626, and it has 27,968 vertices. Santos disproved the bounded conjecture in
2010 in dimension 43, and the smallest dimension we found in work by other
authors is 19. Our polytope comes from a 5-dimensional prismatoid of width 6
with 19 vertices. A second width-6 prismatoid has 20 vertices, answers
Santos's 2010 question and yields a counterexample in dimension 15. From the printed
coordinates, Lean 4 proves both prismatoid widths and the exact graph
diameters of the two polytopes using only its three standard axioms
(Section 7).

**This is not a solution of the Hirsch conjecture.** The conjecture is
already disproved. This is a smaller counterexample. The paper treats
dimension 14 and dimension 15 together. It replaces the
[edition of 27 November 2026](https://github.com/valenvenk/solved-problems/tree/fd043e302d1e8742900bd24dfad5c7e69a4d0007/preprints/A-counterexample-to-the-Hirsch-conjecture-in-dimension-15-November-27-2026),
which treated dimension 15 alone.

## Statement of provenance

The first page of the [paper](paper.pdf) has the statement of provenance.
The facts for this result are below. Each date is the date of a commit to
this repository, in Pacific time.

- **Dimension 15.** First published in commit
  [`6ec8e14`](https://github.com/valenvenk/solved-problems/commit/6ec8e146f91ffd1e20c3948fb9ba75adede088bb)
  on 27 November 2026 (paper, certificates, checkers, two plain Lean files).
  The Lean theorem `polytope15` about the polytope itself: commit
  [`fd043e3`](https://github.com/valenvenk/solved-problems/commit/fd043e302d1e8742900bd24dfad5c7e69a4d0007)
  on the same day.
- **Dimension 14.** The certificates, the checkers and the Lean theorem
  `polytope14` were first published in commit [`0d3216d`](https://github.com/valenvenk/solved-problems/commit/0d3216dec08ecab5b23ac5e04bc3df1cf0e60011) on 28 November 2026. The paper
  followed in a later commit.
- **arXiv.** Not on arXiv.

This is an unrefereed proof.

## What is claimed, and the evidence

| Claim | Evidence |
| :--- | :--- |
| A convex 5-prismatoid of width 6 with 19 vertices exists ([`certs/prismatoid19.txt`](certs/prismatoid19.txt), Table 1 of the paper). | Four exact checkers give 175 facets and width 6. Lean identifies all 19 extreme points and both base facets, counts the 175 facets and proves exact width 6 in the geometric facet graph. |
| The 28 inequalities in [`certs/polytope14_facets.txt`](certs/polytope14_facets.txt) (Table 5) define a simple polytope of dimension 14 with 28 facets, 27,968 vertices and 195,776 edges. Its vertices e_14 and -e_14 are exactly 15 edges apart. The Hirsch bound is 14. | Three exact checkers use the inequalities and the polar. `Hirsch14.paper_polytope` proves boundedness, dimension, the facet, vertex and edge counts, simplicity and the pole distance. Each inequality has an irredundancy witness. |
| The diameter of that polytope is exactly 15, and exactly two of its 391,090,528 pairs of vertices are at distance 15. Walks from -e_14 that increase the number of tight rows shared with e_14 at every edge have at most seven edges (the remark in Section 4). | `Hirsch14.paper_diameter` proves the diameter and identifies both maximizing pairs. `verify/check_diameter.py` computes every pair distance. The increasing-walk counts are established separately by `verify/check_pole_walks.py`. |
| A convex 5-prismatoid of width 6 with exactly 20 vertices exists ([`certs/prismatoid20.txt`](certs/prismatoid20.txt), Table 3). It answers the question of Santos (La Gaceta de la RSME 13 (2010), no. 3, p. 535). | Four exact checkers give 190 facets and width 6. Lean identifies all 20 extreme points and both base facets, counts the 190 facets and proves exact width 6 in the geometric facet graph. |
| The 30 inequalities in [`certs/polytope15_facets.txt`](certs/polytope15_facets.txt) (Table 6) define a simple polytope of dimension 15 with 30 facets, 49,056 vertices and 367,920 edges. Its diameter is exactly 16, attained only by e_15 and -e_15. | Three exact checkers and `verify/check_diameter.py`. `Hirsch15.paper_polytope` gives boundedness, dimension, the facet, vertex and edge counts, simplicity and the pole distance. Each inequality has an irredundancy witness. `Hirsch15.paper_diameter` proves diameter 16 and identifies its unique maximizing pair. |
| The smallest earlier bounded counterexample by other authors that the searches located has dimension 19. The smallest full coordinate description that they located has dimension 20. | Literature searches of 26 and 28 November 2026. Earlier work may have been missed. |

Files:

| Path | Content |
| :--- | :--- |
| [`paper.pdf`](paper.pdf) | The paper |
| [`certs/`](certs/) | The point and inequality coordinates as plain text, and the other certificates used by the table script |
| [`verify/`](verify/) | The exact checkers and their tests. [`verify/standard_tools/`](verify/standard_tools/) is a separate check with lrs, cdd and polymake |
| [`lean/`](lean/) | The proof sources and inputs in `polytope-proofs/`, the public runner and audit, the file and checksum lists, verification records and the [reader guide](lean/README.md) |
| [`build/`](build/) | The LaTeX source and `make_tables.py`, which regenerates Tables 1–6, the numerical macros for the examples and the Python command listing |
| `search/`, `sources/` | The lifting construction, the two programs for the proposition on edge links, and the published examples that one of them reads |

## Check it

Run these commands from this folder. The checkers need Python 3.10 or newer
and the standard library; they use exact integer and rational arithmetic.
These are the main checks. Appendix B gives the Python and Lean commands
with selected output. Its Python listing is `build/tables/commands.tex`.

```bash
python3 -B verify/verify_prismatoid.py certs/prismatoid19.txt 19
python3 -B verify/verify_prismatoid_c.py certs/prismatoid19.txt 19
python3 -B verify/verify_prismatoid.py certs/prismatoid20.txt 20
python3 -B verify/check_polar15.py --dimension 14 certs/polytope14_facets.txt
python3 -B verify/check_diameter.py certs/polytope14_facets.txt
python3 -B verify/check_polar15.py certs/polytope15_facets.txt
python3 -B verify/check_diameter.py certs/polytope15_facets.txt
python3 -B verify/check_patterns.py
```

Expected, in this order:

- `ACCEPT 19 vertices, 175 facets, width 6`
- `ACCEPT 19 vertices (10+9), base facets 23+22, overlay 173 rays and 410 edges, fan distance 4, width 6`
- `ACCEPT 20 vertices, 190 facets, width 6`
- `POLAR 27968 vertices, distance 15`, followed by the 16 layer sizes and the 15 row exchanges
- `diameter 15, attained by 2 pairs`, `no walk of 14 edges joins e_d and -e_d` and, as the last line, `PASS`
- `POLAR 49056 vertices, distance 16`
- `diameter 16, attained by 1 pair`, `no walk of 15 edges joins e_d and -e_d` and `PASS`
- `19 rows: 4 + 4 cells, 16 arrows, Santos pattern, no two-cycle` and `20 rows: 6 + 4 cells, 25 arrows, sole two-cycle (2, 13), three facet-pair witnesses`

Check both the exit code (0) and the output above. To recompute the tables and
the computed numbers about the examples from the certificates (about 10 minutes;
`build/tables/` must stay unchanged):

```bash
python3 -B build/make_tables.py
```

### With standard polytope software, without Lean

[`verify/standard_tools/`](verify/standard_tools/) repeats the checks of the
polytopes and the two prismatoids with lrs, cdd and polymake. These
programs were not written for this paper, and the directory uses none of the
checkers above. It was added in commit [`1dd69e3`](https://github.com/valenvenk/solved-problems/commit/1dd69e31e9ae483fcff86447be2b5d09d80cbadf) on 3 December 2026. The
command below uses lrs for the two polytopes of Appendix A and for the
second 14-dimensional polytope, and polymake for the two prismatoids.
Install lrs and polymake and run it from this folder with Python (about three
minutes):

```bash
python3 -B verify/standard_tools/run.py
```

The last line must be `ALL 35 CHECKS PASSED`. The runner prints it only if
each of the 11 commands that it starts ended without an error and all 35
lines of the five reports are the expected lines. (In the line with the
pairs by distance, it checks the numbers at distance 1 and at the diameter.)
A program that is missing is a failure.
The [README](verify/standard_tools/README.md) of the directory has the commands
for cdd and for polymake on the polytopes, and it says what is checked, why
the numbers prove the claim, and what a reader trusts.

## Lean formalization

With Elan/Lake and Python installed, run from the result folder

```sh
(cd lean && python3 verify-public.py --workers 18)
python3 -B verify/check_lean_data.py   # the matrices and points in the Lean sources are those of certs/
```

Lean 4.36.0 and pinned Mathlib check the stated results using propositional
extensionality, classical choice and quotient soundness. Each proof module
is replayed in the kernel. Theorems 1 and 5 are covered by separate
declarations for their geometric components. The lifts, Santos’s strong $d$-step
theorem (Theorem 9), the edge-link proposition (Proposition 13) and the
simplex property of the 20-vertex hull’s lateral facets lie outside these
proofs.
[Statements, definitions and resource measurements](lean/README.md)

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
@misc{Venkatesh:Hirsch-dimension-14,
  author = {Venkatesh, Valen},
  title = {{A counterexample to the Hirsch conjecture in dimension 14}},
  year = {2026},
  month = nov,
  note = {Produced with the AI systems Claude Fable 5.2 (Anthropic) and GPT-6.2 Astra (OpenAI); see the statement of provenance on the first page},
  howpublished = {\url{https://github.com/valenvenk/solved-problems}}
}
```
