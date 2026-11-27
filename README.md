# Solved problems

This repository holds results on open mathematical problems. Each result
comes with what a reader needs to check it: a paper, the certificate (the
object that proves the claim), programs that check the certificate in exact
arithmetic, and Lean files.

The repository owner directed the work. The project records no external
human referee report. [How the results were produced](#how-the-results-were-produced)

## Navigating the collection

Each result has a folder in [`preprints/`](preprints/). The name of a folder
is the title of the paper and the date of its first edition.

| Result | What is claimed | Evidence | Lean |
| :--- | :--- | :--- | :---: |
| [A counterexample to the Hirsch conjecture in dimension 15](preprints/A-counterexample-to-the-Hirsch-conjecture-in-dimension-15-November-27-2026/) | A simple polytope of dimension 15 with 30 facets in which two vertices are 16 edges apart. The Hirsch bound is 15. | Three exact checkers for the polytope and four for the 20-vertex prismatoid it comes from | 🟢 for the polytope, 🟡 for the prismatoid |

**This is not a solution of the Hirsch conjecture.** Santos disproved the
conjecture for bounded polytopes in 2010, in dimension 43. The result here
is a smaller bounded counterexample. Among earlier
bounded examples, the literature search of 26 November 2026 found a full
coordinate table for the polar of a dimension-20 example. A 2025 paper
gives a 24-vertex starting prismatoid implying dimension 19. The search
found no lower dimension in either category.

For the 15-dimensional polytope, Lean proves full dimension, irredundancy
of the 30 inequalities and exact edge distance 16. The paper identifies
the inequalities with facets. For the starting prismatoid, Lean computes
distance 6 in a graph of facet masks. The paper identifies its steps with
ridge crossings of the convex hull.

A folder contains:

| Path | Content |
| :--- | :--- |
| `README.md` | The claim, the statement of provenance, the commands, the citation |
| `paper.pdf` | The paper |
| `build/` | The LaTeX source of the paper and the script that makes its tables from the certificates |
| `certs/` | The certificates |
| `verify/` | The exact checkers (Python standard library) |
| `lean/` | The Lean files, with what they prove and what they do not |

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
5. **Dead ends are recorded.** The working repository records successful
   and failed attempts.

The first page of the paper gives the contributions of the two systems and
the owner, and the scope of the verification.

## Verification

The folder of a result gives the exact commands. The checkers need Python
3.10 or newer and nothing else. The Lean marks in the table mean:

- ✅ Lean proves the whole claim, with the kernel and the three standard
  axioms only.
- 🟢 A Lean file proves the whole claim but trusts the Lean compiler
  (`native_decide`).
- 🟡 Lean proves a stated part of the claim. The folder says which part.
- ⬜ No Lean proof that compiles.

The Python checkers and Lean are separate judges with different methods.

## Versions and citations

Each folder's `README.md` gives the date of the edition and a BibTeX entry.
The citation uses the repository URL. If you find an error, or earlier work
that a paper does not cite, please open an issue.
