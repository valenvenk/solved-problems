# Solved problems

This repository holds results on open mathematical problems. Each result
comes with what a reader needs to check it: a paper, the certificate (the
object that proves the claim), programs that check the certificate in exact
arithmetic, and Lean files.

The results were found and written by AI systems under the direction of the
repository owner. No human expert has refereed them. Read
[How the results were produced](#how-the-results-were-produced) before you
rely on anything here.

## Navigating the collection

Each result has a folder in [`preprints/`](preprints/). The name of a folder
is the title of the paper and the date of its first edition.

| Result | What is claimed | Evidence | Lean |
| :--- | :--- | :--- | :---: |
| [A counterexample to the Hirsch conjecture in dimension 15](preprints/A-counterexample-to-the-Hirsch-conjecture-in-dimension-15-November-27-2026/) | A simple polytope of dimension 15 with 30 facets in which two vertices are 16 edges apart. The Hirsch bound is 15. | Three exact checkers for the polytope and four for the 20-vertex prismatoid it comes from | 🟡 |

**The Hirsch result is not a solution of the Hirsch conjecture.** Santos
disproved the conjecture for bounded polytopes in 2010, in dimension 43. The
result here is a smaller counterexample. The smallest dimensions that a
literature search of 26 November 2026 found are 20 (with explicit
coordinates) and 19 (implied by a prismatoid with 24 vertices, from 2025).
A search of the literature can be incomplete.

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

Two AI systems did the mathematical work: Claude Code (Anthropic) and Codex
(OpenAI). The owner set the goal, supplied the computing resources and
decided what to publish. The two systems worked under these rules:

1. **A program is the judge.** A result counts only if a small checker
   accepts a certificate in exact arithmetic, or a Lean proof compiles with
   no `sorry` and no new axiom.
2. **The author does not approve the work.** The system that did not
   produce a result reran the checks from a clean copy, read the checker for
   errors, and tried to break the result.
3. **Different authors.** Where possible, the checker and the search
   program have different authors, and a checker never imports search code.
4. **Literature before any claim.** Before a result is called new, the best
   known result is looked up, and only sources that were opened and read are
   cited.
5. **Dead ends are recorded.** The record of all attempts, including the
   failed ones, is in the working repository of the project. It is not part
   of this repository.

Each paper has a statement of provenance on its first page. It says which
system did which part, what the owner did, and what nobody has checked.

## Verification

The folder of a result gives the exact commands. The checkers need Python
3.10 or newer and nothing else. The Lean marks in the table mean:

- ✅ Lean proves the whole claim, with the kernel and the three standard
  axioms only.
- 🟢 A Lean file proves the whole claim but trusts the Lean compiler
  (`native_decide`).
- 🟡 Lean proves a stated part of the claim. The folder says which part.
- ⬜ No Lean proof.

The Python checkers and Lean are separate judges with different methods.

## Versions and citations

Each folder's `README.md` gives the date of the edition and a BibTeX entry.
These papers have no DOI and no peer review. If you find an error, or
earlier work that a paper does not cite, please open an issue.
