#!/usr/bin/env python3
"""Check that the Lean proofs are about the objects of the paper.

usage: python3 verify/check_lean_data.py        (from the result folder)

The Lean statements name a matrix, a list of points and a list of rows.
This program reads them from the Lean sources and compares them with the
certificates, number by number, with exact arithmetic:

- the 28 x 14 and 30 x 15 matrices of the two polytopes with
  certs/polytope14_facets.txt and certs/polytope15_facets.txt (each
  right-hand side 1);
- the 19 and 20 points of the two prismatoids with certs/prismatoid19.txt
  and certs/prismatoid20.txt (the Lean integers divided by 1 and by 10,000;
  the last coordinate is the height 1 or -1);
- the rows of the second pair of Proposition 4 with the number that the
  paper prints (build/tables/numbers.tex).

It also checks that the Lean definitions of the polytope, of a row and of
a point have the text that the README of lean/ shows. Exit code 0 only if
everything agrees. Standard library only.
"""
import re
import sys
from fractions import Fraction
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
LEAN = next((p for p in (ROOT / "lean/polytope-proofs", ROOT / "lean/three-axioms/polytope-proofs") if p.is_dir()), None)
NUMBERS = next((p for p in (ROOT / "build/tables/numbers.tex", ROOT / "paper/tables/numbers.tex") if p.is_file()), None)
problems = []


def need(ok, text):
    if not ok:
        problems.append(text)


def flat(text):
    return " ".join(text.split())


def certificate(name):
    rows = []
    for line in (ROOT / "certs" / name).read_text().splitlines():
        line = line.split("#")[0].strip()
        if line:
            rows.append([Fraction(v) for v in line.split()])
    return rows


def lean_matrix(text):
    body = text[text.index("def rows : Array (Array Int) := #["):]
    body = body[:body.index("\n]")]
    return [[int(v) for v in row.split(",")] for row in re.findall(r"#\[([-0-9, ]+)\]", body)]


if LEAN is None or NUMBERS is None:
    sys.exit("run this from a result folder with lean/polytope-proofs and build/tables/numbers.tex")
sources = {p.relative_to(LEAN).as_posix(): p.read_text() for p in LEAN.rglob("*.lean")}
everything = flat("\n".join(sources.values()))

# The two polytopes.
for d, n in ((14, 28), (15, 30)):
    core = sources[f"OpenMath/Polytope/Polytope{d}GeometryCore.lean"]
    rows = lean_matrix(core)
    cert = certificate(f"polytope{d}_facets.txt")
    need(len(rows) == n and all(len(r) == d for r in rows), f"dimension {d}: the Lean matrix is not {n} x {d}")
    need([r[:-1] for r in cert] == rows, f"dimension {d}: the Lean rows differ from certs/polytope{d}_facets.txt")
    need(all(r[-1] == 1 for r in cert), f"dimension {d}: a right-hand side of the certificate is not 1")
    for snippet in (f"abbrev Point := Fin {d} → ℝ",
                    f"def entry (i : Fin {n}) (k : Fin {d}) : ℤ := (rows[i.val]!)[k.val]!",
                    f"noncomputable def rowEval (i : Fin {n}) (y : Point) : ℝ := ∑ k, (entry i k : ℝ) * y k",
                    "def P : Set Point := {y | ∀ i, rowEval i y ≤ 1}",
                    f"noncomputable def e{d} : Point := Pi.single {d - 1} 1"):
        need(core.count(snippet) == 1, f"dimension {d}: Polytope{d}GeometryCore.lean lacks: {snippet}")

# The two prismatoids.
for snippet in ("def intCoord (p : Point) : Fin 5 → ℤ := ![p.vec.x, p.vec.y, p.vec.z, p.vec.w, if p.upper then 1 else -1]",
                "def divisor (r : ℝ) (k : Fin 5) : ℝ := if k = 4 then 1 else r",
                "noncomputable def realPoint (r : ℝ) (p : Point) (k : Fin 5) : ℝ := (intCoord p k : ℝ) / divisor r k"):
    need(everything.count(flat(snippet)) == 1, f"the Lean sources lack exactly one: {snippet}")
for count, divisor in ((19, 1), (20, 10000)):
    points = [([int(a), int(b), int(c), int(e)], up == "true") for a, b, c, e, up in
              re.findall(r"⟨⟨(-?\d+), (-?\d+), (-?\d+), (-?\d+)⟩, (true|false)⟩", sources[f"Enumerate{count}.lean"])]
    cert = certificate(f"prismatoid{count}.txt")
    need(len(points) == count == len(cert), f"{count} points: the counts differ")
    need(all([Fraction(v, divisor) for v in p] == c[:4] and (1 if up else -1) == c[4] for (p, up), c in zip(points, cert)),
         f"{count} points: the Lean points differ from certs/prismatoid{count}.txt")
    for name, snippet in ((f"Geo{count}.lean", f"def rawPoint (i : Fin {count}) := pts[i.val]!"),
                          (f"Geo{count}.lean", f"noncomputable def point (i : Fin {count}) := realPoint {divisor} (rawPoint i)"),
                          (f"Upper{count}.lean", "noncomputable def Q : Set R5 := convexHull ℝ (range point)")):
        need(sources[name].count(snippet) == 1, f"{name} lacks: {snippet}")

# The second pair of Proposition 4.
second = re.search(r"def secondRows : List Nat := \[([0-9,]+)\]", sources["Diam14Core.lean"])
printed = re.search(r"\\newcommand\{\\FourteenSecondPairRows\}\{(.*)\}", NUMBERS.read_text())
need(second and printed and [int(v) for v in second[1].split(",")] == [int(v) for v in re.findall(r"\d+", printed[1])],
     "the rows of the second pair in Diam14Core.lean differ from Proposition 4")

for text in problems:
    print("FAIL:", text)
if problems:
    sys.exit(1)
print("PASS: the Lean matrices, points and second pair are those of the certificates and of Proposition 4")
