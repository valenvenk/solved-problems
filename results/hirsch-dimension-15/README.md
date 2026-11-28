# A counterexample to the Hirsch conjecture in dimension 15

Valen Venkatesh · November 27, 2026 edition

[Paper](paper.pdf) · [Certificates](certs/) · [Exact checkers](verify/) · [Lean files and their scope](lean/README.md)

Santos disproved the bounded Hirsch conjecture in 2010 with a polytope of
dimension 43. We give a bounded counterexample in dimension 15. Its 30 facet
inequalities have integer coefficients of absolute value at most 13,861.
They define a simple polytope with 49,056 vertices, two of which are 16
edges apart, exceeding the Hirsch bound of 15. The construction starts from
a 5-dimensional prismatoid of width 6 with 20 vertices. The smallest such
prismatoid we found in the literature has 24 vertices and yields dimension
19. Exact computations check both the starting prismatoid and the final
inequalities. For the real set defined by the 30 inequalities, Lean 4 proves
boundedness, full dimension and irredundancy. It counts 49,056 extreme
points, each on exactly 15 of the hyperplanes, and proves that the edge
distance between the two specified vertices is exactly 16. The proof
trusts the Lean compiler for one integer computation. The identification of the 30
inequalities with the facets uses standard polytope theory outside Lean. For
the prismatoid, a Lean file checks the width in a graph of facet masks. The
step from that graph to the prismatoid and the strong d-step theorem are not
formalised.

**This is not a solution of the Hirsch conjecture.** The conjecture is
already disproved. This is a smaller counterexample.

## Statement of provenance

The [general statement of provenance](../../README.md#statement-of-provenance)
applies to this result. The facts for this result are:

- **Result.** A simple polytope of dimension 15 with 30 facets in which two
  vertices are 16 edges apart. The Hirsch bound is 15.
- **Produced.** 26 November 2026. On that date the starting prismatoid with
  20 vertices was found and the polytope was constructed from it.
- **Formally verified.** 27 November 2026, with Lean 4.36.0 and Mathlib
  v4.36.0: the theorem `polytope15` about the polytope itself. The recorded
  run was on an x86-64 machine, not on the DGX Spark. Two plain Lean files
  of 26 November 2026 check finite parts: the distance 16 in a graph of row
  exchanges, and the width 6 of the prismatoid in a graph of facet masks.
  Their recorded runs were on aarch64. The section
  [Lean formalization](#lean-formalization) says what Lean trusts and what
  is outside Lean.
- **First published.** GitHub repository at
  <https://github.com/valenvenk/solved-problems> (commit
  [`6ec8e14`](https://github.com/valenvenk/solved-problems/commit/6ec8e146f91ffd1e20c3948fb9ba75adede088bb),
  27 November 2026, 00:00:33 PST): the paper, the certificates, the checkers
  and the two plain Lean files. The Lean theorem about the polytope itself
  followed (commit
  [`fd043e3`](https://github.com/valenvenk/solved-problems/commit/fd043e302d1e8742900bd24dfad5c7e69a4d0007),
  27 November 2026, 00:53:23 PST).
- **arXiv.** Not on arXiv yet. This line will give the arXiv identifier.

The first page of the [paper](paper.pdf) has a longer statement for this
result. It says which system did which part.

## What is claimed, and the evidence

| Claim | Evidence |
| :--- | :--- |
| A convex 5-prismatoid of width 6 with 20 vertices exists ([`certs/prismatoid20.txt`](certs/prismatoid20.txt)). | Four exact checkers give width 6. Three count 190 facets directly. The normal-fan checker finds 188 rays, one per lateral facet, in addition to the two bases. |
| The 30 inequalities in [`certs/codex_polytope15_facets.txt`](certs/codex_polytope15_facets.txt) define a simple polytope of dimension 15 with 30 facets and 49,056 vertices. Its vertices e_15 and -e_15 are 16 edges apart. | One exact checker uses the inequalities and two use the vertices of the polar. Lean proves the count of extreme points, the edge distance, full dimension and irredundancy. The paper explains why the 30 inequalities therefore define 30 facets. This verification is independent of Santos's theorem. |
| The smallest earlier bounded counterexample the search located has dimension 19. The smallest full coordinate description it located has dimension 20. | Literature search of 26 November 2026. Earlier work may have been missed. |

Files:

| Path | Content |
| :--- | :--- |
| [`paper.pdf`](paper.pdf) | The paper (10 pages) |
| [`certs/prismatoid20.txt`](certs/prismatoid20.txt) | The 20 vertices of the prismatoid |
| [`certs/codex_polytope15_facets.txt`](certs/codex_polytope15_facets.txt) | The 30 inequalities of the polytope |
| [`certs/codex_polytope15.txt`](certs/codex_polytope15.txt) | The same 30 vectors, as the vertices of the polar prismatoid |
| `certs/spark_prismatoid20_flex28-a.txt`, `certs/codex_polytope15_spark*.txt` | A second 20-vertex prismatoid and the polytope it gives |
| [`verify/`](verify/) | The exact checkers and their tests |
| [`lean/`](lean/) | The Lean files: a small Lake project with Mathlib for the proof about the polytope, and two plain Lean files |
| [`build/`](build/) | The LaTeX source and `make_tables.py` |
| `search/`, `sources/` | The lifting construction, two scripts that the paper names, and the published examples that one of them reads |

Some comments in the programs name files of the working repository of the
project (for example `AGENTS.md`, `STATEMENT.md`, `LOG.md`). Those files are
not part of this repository. "The Spark" in a comment is the NVIDIA DGX
Spark that ran the long searches.

## Check it

Run these commands from this result folder. The seven checkers use
Python 3.10 or newer, the standard library and exact integer or rational
arithmetic. Allow a few minutes for the final checker.

```bash
python3 -B verify/verify_prismatoid.py certs/prismatoid20.txt 20
python3 -B verify/verify_prismatoid_b.py certs/prismatoid20.txt 20
python3 -B verify/verify_prismatoid_c.py certs/prismatoid20.txt 20
python3 -B verify/spark_check_width.py certs/prismatoid20.txt 20
python3 -B verify/check_polar15.py certs/codex_polytope15_facets.txt
python3 -B verify/verify_polytope15.py certs/codex_polytope15.txt
python3 -B verify/verify_simplicial_width.py certs/codex_polytope15.txt 16
```

Expected:

- `ACCEPT 20 vertices, 190 facets, width 6`
- one JSON line with `"vertices": 20`, 190 entries in `facets` and `"width": 6`
- `ACCEPT 20 vertices (10+10), base facets 26+24, overlay 188 rays and 445 edges, fan distance 4, width 6`
- `PASS 20 vertices (10+10), f-vector [20, 159, 446, 495, 190], width 6`
- `POLAR 49056 vertices, distance 16`, followed by the 17 layer sizes and the 16 row exchanges
- `ACCEPT dimension 15, 30 vertices, 49056 facets, width 16`
- `ACCEPT dimension 15, 30 vertices, 49056 facets (all simplices), 367920 ridges, width 16`

A checker exits with code 0 only if it accepts.

To regenerate the paper's three tables and its numerical macros from the
certificates and lift sequence, run the following command (about 4 minutes).

```bash
python3 -B build/make_tables.py
```

## Lean formalization

Lean 4.36.0. The folder [`lean/`](lean/) is a small Lake project with
Mathlib, and it also holds two plain Lean files.
[`lean/README.md`](lean/README.md) gives the statements of the main
theorems, their axioms, the recorded compile times and what is not proved
in Lean.

**The polytope: 🟢, Lean proves the claim and trusts the compiler for one
computed fact.** The theorem `polytope15` in
[`lean/Polytope15Geometry.lean`](lean/Polytope15Geometry.lean) is about the
set P of all real points y with p_i . y <= 1 for the 30 rows. A vertex is
an extreme point of P. Two distinct points form an edge when their segment
is an extreme subset of P, in Mathlib's sense. The general lemmas are in
[`lean/OpenMath/Polytope/VertexEdge.lean`](lean/OpenMath/Polytope/VertexEdge.lean);
the kernel checks them with the three standard axioms. One `native_decide`
checks integer facts about a table of the 49,056 points. Not in Lean: that
an inequality that is not redundant defines a facet (the theorem says "30
inequalities, none redundant, full dimension" where the paper says "30
facets"), and the construction of the polytope from the prismatoid.

**The prismatoid: 🟡, Lean proves a stated part.**
[`lean/Prismatoid20.lean`](lean/Prismatoid20.lean) finds 190 facet masks
by enumerating supporting hyperplanes spanned by five affinely independent
points. Two distinct masks are adjacent when they share at least four
points. Lean checks that the two bases are at distance 6 in this graph
using `native_decide`. The paper identifies the masks with facets and
adjacency with ridge crossings in the convex hull. The strong d-step
theorem used for the general construction is due to Santos and is outside Lean.

[`lean/Polytope15.lean`](lean/Polytope15.lean) is an earlier, second check
of the distance 16, in a graph of row exchanges and with another
certificate.

With Lean 4.36.0 and Lake available, start in this result folder.
The cache command downloads the pinned dependencies on a fresh installation.

```bash
(
  set -e
  cd lean
  lake exe cache get
  lake build OpenMath
  lake env lean ./Polytope15Geometry.lean  # recorded run: 120.2 s, 3.70 GB
  lean Prismatoid20.lean                 # 180 s, 376 MiB
  lean Polytope15.lean                   # 91 min, up to 8 cores, 5.4 GB
)
```

## Manuscript files

- [`build/main.tex`](build/main.tex), [`build/references.bib`](build/references.bib)
- [`build/tables/`](build/tables/): written by `build/make_tables.py`

From this result folder, rebuild the PDF with pdfLaTeX and BibTeX.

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
@misc{venkatesh2026hirsch15,
  author = {Venkatesh, Valen},
  title = {{A counterexample to the Hirsch conjecture in dimension 15}},
  year = {2026},
  month = nov,
  note = {Produced with the AI systems Claude Code (Anthropic) and Codex (OpenAI); see the statement of provenance on the first page},
  howpublished = {\url{https://github.com/valenvenk/solved-problems/blob/main/results/hirsch-dimension-15/paper.pdf}}
}
```

To cite a fixed version, put the commit hash in the URL in place of `main`.
Cite Santos's 2010 counterexample and the other earlier work separately. The
paper lists them.
