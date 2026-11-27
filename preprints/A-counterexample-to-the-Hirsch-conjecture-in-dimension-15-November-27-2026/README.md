# [A counterexample to the Hirsch conjecture in dimension 15](paper.pdf)

Valen Venkatesh · November 27, 2026 edition

Santos disproved the bounded Hirsch conjecture in 2010 with a polytope of
dimension 43. This paper gives a bounded counterexample in dimension 15. Its
30 facet inequalities have integer coefficients of absolute value at most
13,861. They define a simple polytope with 49,056 vertices, two of which are
16 edges apart, which exceeds the Hirsch bound of 15. The construction starts
from a 5-dimensional prismatoid of width 6 with 20 vertices. The smallest
such prismatoid found in the literature has 24 vertices and yields dimension
19. Exact computations check both the starting prismatoid and the final
inequalities. Two Lean 4 files check a stated part of the claims.

**This is not a solution of the Hirsch conjecture.** The conjecture is
already disproved. This is a smaller counterexample.

## Statement of provenance

The author directed this work and is responsible for its publication. The
mathematical content was produced in November 2026 by two AI systems, Claude
Code (Anthropic) and Codex (OpenAI). Claude Code selected the problem, wrote
the search programs that found the two 20-vertex prismatoids, and wrote the
Lean files and the first draft of the text. Codex constructed the explicit
polytopes of dimension 15, researched the literature and reviewed the draft.
Both systems wrote exact checkers, and for each certificate the system that
had not produced it reran the verification and reviewed the checks. The
author set the goal, supplied the computing resources and decided what to
publish; the programs, the proofs and the text were written by the two
systems. No human expert has refereed the paper. Its claims rest on
certificates and on exact computations that a reader can repeat; the two
Lean files check a stated part of them. The statement that no smaller
example has been published rests on a literature search of 26 November 2026
and may be incomplete. Reports of errors and of earlier work are welcome as
issues in this repository.

The same statement is on the first page of the paper.

## What is claimed, and the evidence

| Claim | Evidence |
| :--- | :--- |
| A convex 5-prismatoid of width 6 with 20 vertices exists ([`certs/prismatoid20.txt`](certs/prismatoid20.txt)). | Four exact checkers with different methods, by different authors, give the same 190 facets and width 6. |
| The 30 inequalities in [`certs/codex_polytope15_facets.txt`](certs/codex_polytope15_facets.txt) define a simple polytope of dimension 15 with 30 facets and 49,056 vertices, and its vertices e_15 and -e_15 are 16 edges apart. | Three exact checkers: one works on the inequalities, two on the 30 vertices of the polar polytope. This check does not use Santos's theorem. |
| No smaller bounded counterexample has been published. | A literature search of 26 November 2026. This is a search, not a proof. |

Files:

| Path | Content |
| :--- | :--- |
| [`paper.pdf`](paper.pdf) | The paper (10 pages) |
| [`certs/prismatoid20.txt`](certs/prismatoid20.txt) | The 20 vertices of the prismatoid |
| [`certs/codex_polytope15_facets.txt`](certs/codex_polytope15_facets.txt) | The 30 inequalities of the polytope |
| [`certs/codex_polytope15.txt`](certs/codex_polytope15.txt) | The same 30 vectors, as the vertices of the polar prismatoid |
| `certs/spark_prismatoid20_flex28-a.txt`, `certs/codex_polytope15_spark*.txt` | A second 20-vertex prismatoid and the polytope it gives |
| [`verify/`](verify/) | The exact checkers and their tests |
| [`lean/`](lean/) | The two Lean files |
| [`build/`](build/) | The LaTeX source and `make_tables.py` |
| `search/`, `sources/` | The lifting construction, two scripts that the paper names, and the published examples that one of them reads |

Some comments in the programs name files of the working repository of the
project (for example `AGENTS.md`, `STATEMENT.md`, `LOG.md`). Those files are
not part of this repository. "The Spark" in a comment is the machine that ran
the long searches.

## Check it

Run the commands from this folder. They need Python 3.10 or newer and
nothing else. All arithmetic is exact (integers and rationals). The first
four commands take seconds, the fifth about 20 seconds, the sixth about 2
minutes.

```bash
python3 -B verify/verify_prismatoid.py certs/prismatoid20.txt 20
python3 -B verify/verify_prismatoid_b.py certs/prismatoid20.txt 20
python3 -B verify/verify_prismatoid_c.py certs/prismatoid20.txt 20
python3 -B verify/check_polar15.py certs/codex_polytope15_facets.txt
python3 -B verify/verify_polytope15.py certs/codex_polytope15.txt
python3 -B verify/verify_simplicial_width.py certs/codex_polytope15.txt 16
```

Expected:

- `ACCEPT 20 vertices, 190 facets, width 6`
- one JSON line with 20 vertices and 190 facets
- one `ACCEPT` line
- `POLAR 49056 vertices, distance 16`, and the sizes of the 17 layers
- `ACCEPT dimension 15, 30 vertices, 49056 facets, width 16`
- `ACCEPT dimension 15, 30 vertices, 49056 facets (all simplices), 367920 ridges, width 16`

A checker exits with code 0 only if it accepts.

The tables and the computed numbers of the paper come from the certificates
through these checkers (about 4 minutes):

```bash
python3 -B build/make_tables.py
```

## Lean formalization

Two Lean 4 files, plain Lean 4.36.0 without Mathlib. The mark is 🟡: Lean
proves a stated part of the claims.

- [`lean/Prismatoid20.lean`](lean/Prismatoid20.lean): for the 20 points, the
  sets of points on supporting hyperplanes (190 of them) and distance 6
  between the two bases in the graph of these sets.
- [`lean/Polytope15.lean`](lean/Polytope15.lean): for the 30 inequalities,
  the theorem `distance_is_16`. The two sets of 15 tight rows that belong to
  e_15 and -e_15 pass the file's vertex test, a walk of 16 exchanges of one
  row joins them, and every such walk has at least 16 exchanges.

Both files use `native_decide` for the large computations, so they trust the
Lean compiler there. **Not proved in Lean:** that these finite definitions
are the facets, vertices and edges of the real convex polytopes, and
Santos's theorem. The exact Python checkers and the arguments in the paper
cover those steps. [`lean/README.md`](lean/README.md) lists every theorem,
its axioms, and the compile times.

```bash
cd lean
lean Prismatoid20.lean     # about 3 minutes, 0.4 GB
lean Polytope15.lean       # about 91 minutes on 8 cores, 5.4 GB
```

## Manuscript files

- [`build/main.tex`](build/main.tex), [`build/references.bib`](build/references.bib)
- [`build/tables/`](build/tables/): written by `build/make_tables.py`

```sh
cd build
pdflatex main.tex && bibtex main && pdflatex main.tex && pdflatex main.tex
cp main.pdf ../paper.pdf
```

## Citation

```bibtex
@misc{Venkatesh:Hirsch-dimension-15-November-27-2026,
  author = {Venkatesh, Valen},
  title = {{A counterexample to the Hirsch conjecture in dimension 15}},
  year = {2026},
  month = nov,
  note = {Produced with the AI systems Claude Code (Anthropic) and Codex (OpenAI); see the statement of provenance on the first page},
  howpublished = {\url{https://github.com/valenvenk/solved-problems/blob/main/preprints/A-counterexample-to-the-Hirsch-conjecture-in-dimension-15-November-27-2026/paper.pdf}}
}
```
