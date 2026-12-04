# Solved problems

This repository holds results on open mathematical problems. Each result
comes with what a reader needs to check it: a paper, the certificate (the
object that proves the claim), programs that check the certificate in exact
arithmetic and, where the table says so, Lean files.

The repository owner directed the work. The project records no external
human referee report. [How the results were produced](#how-the-results-were-produced)

## Navigating the collection

Each result has a folder in [`preprints/`](preprints/). The name of a folder
is the title of the paper and the date of its first edition. The folder's
`README.md` gives the date of the current edition.

| Result | What is claimed | Evidence | Lean |
| :--- | :--- | :--- | :---: |
| [A counterexample to the Hirsch conjecture in dimension 13](preprints/A-counterexample-to-the-Hirsch-conjecture-in-dimension-13-December-3-2026/) | A simple polytope of dimension 13 with 26 facets in which two vertices are 14 edges apart. The Hirsch bound is 13. It is the result of eight wedges of a simple 5-polytope with 18 facets in which two vertices have no non-revisiting path. The same short paper has a second polytope of dimension 14 with 28 facets, from nine wedges, in which two vertices are 15 edges apart. | Two exact checkers that start from the point sets, a third program with no shared code on the polars, and lrs on the 26 inequalities | ⬜ |
| [A counterexample to the Hirsch conjecture in dimension 14](preprints/A-counterexample-to-the-Hirsch-conjecture-in-dimension-14-November-28-2026/) | A simple polytope of dimension 14 with 28 facets in which two vertices are 15 edges apart. The Hirsch bound is 14. The same paper has a polytope of dimension 15 with 30 facets in which two vertices are 16 edges apart. | Three checks of each pole distance, an all-pairs diameter computation for each polytope, and four width checks for each starting prismatoid | ✅ for both inequality polytopes, 🟡 for the two prismatoid theorems |

**This is not a solution of the Hirsch conjecture.** Santos disproved the
conjecture for bounded polytopes in 2010, in dimension 43. The results here
are smaller bounded counterexamples. Among earlier
bounded examples, the literature searches of 26 and 28 November 2026 found
a full coordinate table for the polar of a dimension-20 example. A 2025
paper gives a 24-vertex starting prismatoid implying dimension 19. The
searches found no lower dimension in either category.

The paper on dimension 14 treats dimension 14 and dimension 15 together. It replaces the
[edition of 27 November 2026](https://github.com/valenvenk/solved-problems/tree/fd043e302d1e8742900bd24dfad5c7e69a4d0007/preprints/A-counterexample-to-the-Hirsch-conjecture-in-dimension-15-November-27-2026),
which treated dimension 15 alone. That archive also has a second
construction in dimension 15 and an earlier Lean proof in a graph of row
exchanges, which this paper leaves out.

For the two bounded polytopes of that paper, Lean proves that every printed inequality
defines a distinct, necessary facet. It counts all vertices and edges.
The pole distances and exact diameters are 15 and 16, respectively.
Exactly two unordered pairs attain 15 in dimension 14, and only the poles
attain 16 in dimension 15. For the two starting prismatoids Lean proves
the vertex and facet counts (19 and 175, 20 and 190), identifies both bases
and proves width 6. These are separate statements covering parts of
Theorems 1 and 5. The proofs use only the three standard axioms.

A folder contains:

| Path | Content |
| :--- | :--- |
| `README.md` | The claim, publication history, link to the paper's statement of provenance, verification commands and citation |
| `paper.pdf` | The paper |
| `build/` | The LaTeX source of the paper and the script that makes its tables from the certificates |
| `certs/` | The certificates |
| `verify/` | The exact checkers (Python standard library) |
| `lean/` | The Lean proofs and inputs, the verification command, the axiom audit and the statements and definitions |
| `search/`, `sources/` | Other programs that the paper names, and published examples that they read |

The folder of the paper on dimension 13 has `README.md`, `paper.pdf`,
`build/`, `certs/` and `verify/` only. It has no Lean files.

## How the results were produced

Claude Code (Anthropic) and Codex (OpenAI) produced the constructions,
checkers and manuscript. The owner set the goal, provided the machine for
the long searches and chose what to publish. The project uses these rules.

1. **A program is the judge.** A result counts only if a small checker
   accepts a certificate in exact arithmetic, or a Lean proof compiles with
   no `sorry` and no new axiom.
2. **Independent review.** The other system reruns the checks from a clean
   copy, reads the checker for errors and compares the claim with the
   problem statement.
3. **Different authors.** Where possible, the certificate checker and the
   search program have different authors. Certificate checkers do not
   import search code.
4. **Literature before any claim.** Before a result is called new, the best
   known result is looked up, and only sources that were opened and read are
   cited.

The first page of a paper has its statement of provenance.

## Verification

The folder of a result gives the exact commands. The checkers need Python
3.10 or newer and nothing else. The Lean marks in the table mean:

- ✅ Lean proves the whole claim, with the kernel and the three standard
  axioms only.
- 🟢 A Lean file proves the whole claim but trusts the Lean compiler
  (`native_decide`).
- 🟡 Lean proves a stated part of the claim. The folder says which part.
- ⬜ No Lean proof is included in the folder.

The Python checkers and Lean are separate judges with different methods.

## Versions and citations

Each folder's `README.md` gives the date of the edition and a BibTeX entry.
The citation uses the repository URL. If you find an error, or earlier work
that a paper does not cite, please open an issue.
