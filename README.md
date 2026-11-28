# Solved problems

Results on open mathematical problems. Each result comes with what a reader
needs to check it: a paper, the certificate (the object that proves the
claim), programs that check the certificate in exact arithmetic, and Lean 4
files.

Valen Venkatesh directed the work. The project records no external human
referee report.

[Statement of provenance](#statement-of-provenance) · [Layout](#layout) · [Verification](#verification) · [License](#license) · [How to cite](#how-to-cite)

## Results

| Problem | Result | Lean verification status |
| :--- | :--- | :---: |
| [Hirsch conjecture, bounded case](results/hirsch-dimension-15/) | A counterexample in dimension 15: a simple polytope with 30 facets in which two vertices are 16 edges apart. The Hirsch bound is 15. | 🟢 for the polytope, 🟡 for the prismatoid |

The Lean marks mean:

- ✅ Lean proves the whole claim, with the kernel and the three standard
  axioms only.
- 🟢 A Lean file proves the whole claim but trusts the Lean compiler
  (`native_decide`).
- 🟡 Lean proves a stated part of the claim. The folder says which part.
- ⬜ No Lean proof that compiles.

**The Hirsch result is not a solution of the Hirsch conjecture.** Santos
disproved the conjecture for bounded polytopes in 2010, in dimension 43. The
result here is a smaller bounded counterexample. Among earlier bounded
examples, the literature search of 26 November 2026 found a full coordinate
table for the polar of a dimension-20 example. A 2025 paper gives a
24-vertex starting prismatoid implying dimension 19. The search found no
lower dimension in either category.

Three exact checkers accept the polytope and four accept the 20-vertex
prismatoid it comes from. For the 15-dimensional polytope, Lean proves full
dimension, irredundancy of the 30 inequalities and exact edge distance 16.
The paper identifies the inequalities with facets. For the starting
prismatoid, Lean computes distance 6 in a graph of facet masks. The paper
identifies its steps with ridge crossings of the convex hull.
[Lean scope](results/hirsch-dimension-15/lean/README.md)

## Statement of provenance

Valen Venkatesh directed this work, provided the compute, and chose to
publish each paper and its verification files. All proof work and Lean code
generation were conducted using an AI-assisted workflow designed by Valen.
Proofs were done by both Claude Fable 5.2 and GPT-6.2 Astra, either in
parallel or in series. Some subtasks may be delegated to Qwen3.8-Flash-Next
running on an NVIDIA DGX Spark. The Lean proof assistant (version 4.36.0)
checks the claims that each result page marks as proved in Lean. It does not
check every claim. Each result page states what Lean proves, what Lean
trusts and what is outside Lean. Lean ran locally on the CPU of the DGX
Spark, except where a result page names another machine.

Each result page adds the facts for that result: the result, when it was
produced, when it was formally verified, and where and when it was first
published. Each date is the time of the commit that put the item in this
repository, in Pacific time. The work itself is earlier than its commit.

## Layout

- `results/`: one folder per result.
- `CITATION.cff`: the citation data for the repository.
- `LICENSE`, `LICENSE-CC-BY-4.0`: the two licenses.
- `preprints/`: a pointer for links to the former location of the Hirsch
  result.

A result folder contains:

| Path | Content |
| :--- | :--- |
| `README.md` | The claim, the statement of provenance, the commands, the citation |
| `paper.pdf` | The paper |
| `build/` | The LaTeX source of the paper and the script that makes its tables from the certificates |
| `certs/` | The certificates |
| `verify/` | The exact checkers (Python standard library) |
| `lean/` | The Lean files, with what they prove and what they do not |

## Verification

The folder of a result gives the exact commands. The checkers need Python
3.10 or newer and nothing else. The Lean files need the Lean version that
the folder pins. The Python checkers and Lean are separate judges with
different methods.

If you find an error, or earlier work that a paper does not cite, please
open an issue.

## License

- The programs and the Lean files are under the [MIT License](LICENSE).
- The papers, their LaTeX sources, the certificates and the README texts
  are under the [Creative Commons Attribution 4.0 International
  License](LICENSE-CC-BY-4.0) (CC BY 4.0).
- A `sources/` folder holds data from the publications that its files name.
  The two licenses do not cover those files.

## How to cite

GitHub's **Cite this repository** control reads [`CITATION.cff`](CITATION.cff).
The repository-level author is Valen Venkatesh.

To cite one result, cite its paper. The `README.md` in the folder of the
result gives a BibTeX entry. To cite a fixed version, put the commit hash in
the URL in place of `main`. Cite the original problem and the earlier work
separately. The paper lists them.

Suggested BibTeX for the repository:

```bibtex
@misc{venkatesh2026solvedproblems,
  author       = {Venkatesh, Valen},
  title        = {Solved problems},
  year         = {2026},
  howpublished = {GitHub repository},
  url          = {https://github.com/valenvenk/solved-problems},
  note         = {Produced with AI systems; see the statement of provenance}
}
```

The papers are not on arXiv yet. The statement of provenance of each result
will give the arXiv identifier when the paper is there.
