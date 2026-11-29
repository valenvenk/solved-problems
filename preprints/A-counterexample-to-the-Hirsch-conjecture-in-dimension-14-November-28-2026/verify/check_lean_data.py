#!/usr/bin/env python3
"""Check that the Lean proofs are about the objects of the paper.

usage: python3 verify/check_lean_data.py        (from the result folder)

The Lean statements name a matrix, a list of points and a list of rows.
This program compares the complete declarations in the named Lean sources
with literals reconstructed from the certificates, with exact arithmetic:

- the 28 x 14 and 30 x 15 matrices of the two polytopes with
  certs/polytope14_facets.txt and certs/polytope15_facets.txt (each
  right-hand side 1);
- the 19 and 20 points of the two prismatoids with certs/prismatoid19.txt
  and certs/prismatoid20.txt (the Lean integers divided by 1 and by 10,000;
  the last coordinate is the height 1 or -1);
- the rows of the second pair with the literal list in build/tables/numbers.tex
  and its use in the LaTeX source of Proposition 4.

It also checks that the Lean definitions of the polytope, of a row and of
a point have the text that the README of lean/ shows. Exit code 0 only if
everything agrees. The source checks are specific to the reviewed Lean edition.
Any change to its Lean sources requires a new review. Standard library only.
"""
import hashlib
import re
import sys
from fractions import Fraction
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent


def require(condition, message):
    if not condition:
        raise ValueError(message)


def certificate(name, count, width):
    rows = []
    for line in (ROOT / "certs" / name).read_text().splitlines():
        fields = line.partition("#")[0].split()
        if fields:
            require(len(fields) == width, f"{name}: expected {width} entries per row")
            rows.append([Fraction(field) for field in fields])
    require(len(rows) == count, f"{name}: expected {count} rows")
    return rows


def integer(value):
    require(value.denominator == 1, f"expected an integer, got {value}")
    return str(value.numerator)


def reviewed_sources(lean):
    # The declarations and their namespaces/imports were read in these exact
    # modules. Pin the edition so comments or unused definitions in an altered
    # module cannot stand in for the declarations the compiled proofs use.
    manifest = (lean.parent / "PUBLIC-SHA256SUMS").read_bytes()
    require(hashlib.sha256(manifest).hexdigest() == "2c933c197f928677f039ba7ad0bcc6f9f9115bb9a79b04801e89d68a7bd32c92",
            "Lean source manifest differs from the reviewed edition")
    sources = {}
    for line in manifest.decode().splitlines():
        digest, name = line.split("  ")
        if name.endswith(".lean"):
            data = (lean.parent / name).read_bytes()
            require(hashlib.sha256(data).hexdigest() == digest, f"{name} differs from the reviewed Lean source")
            sources[name] = data.decode()
    return sources


def check(sources, file, *declarations):
    text = " ".join(sources["polytope-proofs/" + file].split())
    for expected in declarations:
        name = re.match(r"(?:noncomputable )?(?:def|abbrev|structure) (\w+)", expected)[1]
        require(text.count(" ".join(expected.split())) == 1, f"{file}: declaration {name} differs")


def check_polytopes(sources):
    for d in (14, 15):
        n = 2 * d
        name = f"polytope{d}_facets.txt"
        rows = certificate(name, n, d + 1)
        require(all(row[-1] == 1 for row in rows), f"{name}: every right-hand side must be 1")
        literals = ["#[" + ", ".join(integer(v) for v in row[:-1]) + "]" for row in rows]
        namespace = f"Polytope{d}Geometry"
        check(sources, f"OpenMath/Polytope/{namespace}Core.lean",
              f"abbrev Point := Fin {d} → ℝ",
              "def rows : Array (Array Int) := #[ " + ", ".join(literals) + " ]",
              f"def entry (i : Fin {n}) (k : Fin {d}) : ℤ := (rows[i.val]!)[k.val]!",
              f"noncomputable def rowEval (i : Fin {n}) (y : Point) : ℝ := ∑ k, (entry i k : ℝ) * y k",
              "def P : Set Point := {y | ∀ i, rowEval i y ≤ 1}",
              f"""noncomputable def rowLinear (i : Fin {n}) : Point →ₗ[ℝ] ℝ where
                  toFun := rowEval i
                  map_add' x y := by simp [rowEval, mul_add, Finset.sum_add_distrib]
                  map_smul' a x := by simp [rowEval, Finset.mul_sum, mul_left_comm]""",
              f"noncomputable def e{d} : Point := Pi.single {d - 1} 1")


def check_prismatoids(sources):
    check(sources, "Frames.lean",
          "structure Vec where x : Int y : Int z : Int w : Int deriving DecidableEq, Inhabited",
          "structure Point where vec : Vec upper : Bool deriving Inhabited",
          "abbrev Points := List Point")
    check(sources, "RealHull.lean",
          "abbrev R5 := Fin 5 → ℝ",
          "def intCoord (p : Point) : Fin 5 → ℤ := ![p.vec.x, p.vec.y, p.vec.z, p.vec.w, if p.upper then 1 else -1]",
          "def divisor (r : ℝ) (k : Fin 5) : ℝ := if k = 4 then 1 else r",
          "noncomputable def realPoint (r : ℝ) (p : Point) (k : Fin 5) : ℝ := (intCoord p k : ℝ) / divisor r k")
    for n, divisor in ((19, 1), (20, 10000)):
        name = f"prismatoid{n}.txt"
        literals = []
        for row in certificate(name, n, 5):
            require(row[-1] in (-1, 1), f"{name}: expected height 1 or -1")
            coords = ", ".join(integer(v * divisor) for v in row[:4])
            upper = "true" if row[-1] == 1 else "false"
            literals.append(f"⟨⟨{coords}⟩, {upper}⟩")
        check(sources, f"Enumerate{n}.lean", "def pts : Points := [ " + ", ".join(literals) + " ]")
        check(sources, f"Geo{n}.lean",
              f"def rawPoint (i : Fin {n}) := pts[i.val]!",
              f"noncomputable def point (i : Fin {n}) := realPoint {divisor} (rawPoint i)")
        check(sources, f"Upper{n}.lean",
              f"noncomputable def pn (i : Nat) : R5 := realPoint {divisor} (pts[i]!)",
              "noncomputable def Q : Set R5 := convexHull ℝ (range point)")


def tex_source(path):
    return re.sub(r"(\\[^\n])|%[^\n]*", lambda match: match[1] or "", path.read_text())


def check_second_pair(sources, paper):
    macro = r"\FourteenSecondPairRows"
    numbers = tex_source(paper.parent / "tables/numbers.tex")
    # numbers.tex is generated as one macro definition per line.
    for line in numbers.splitlines():
        require(not line.strip() or re.fullmatch(r"\\newcommand\{\\[A-Za-z]+\}\{(?:[A-Za-z0-9(),. -]|\\[ {}]|\{,\})*\}", line),
                "unexpected command in tables/numbers.tex")
    definitions = [line for line in numbers.splitlines() if macro in line]
    require(len(definitions) == 1, "expected one FourteenSecondPairRows definition")
    match = re.fullmatch(r"\\newcommand\{" + re.escape(macro) + r"\}\{(\d+(?:,\\ \d+)*)\}", definitions[0])
    require(match, "invalid FourteenSecondPairRows list")
    rows = [int(v) for v in match[1].split(",\\ ")]
    require(len(rows) == len(set(rows)) == 14 and all(1 <= v <= 28 for v in rows),
            "FourteenSecondPairRows must contain 14 distinct rows of 1 through 28")
    manuscript = tex_source(paper)
    require(manuscript.count(r"\input{tables/numbers.tex}") == 1 and manuscript.count(macro) == 1,
            "expected the manuscript to use tables/numbers.tex and FourteenSecondPairRows")
    prop = re.findall(r"\\begin\{proposition\}\\label\{prop:diameter\}(.*?)\\end\{proposition\}", manuscript, re.S)
    expected = r"""The diameter of $P$ is exactly $\FourteenDiameter$. Among the
        $\FourteenPairs$ unordered pairs of distinct vertices of $P$, exactly two are at
        distance $\FourteenDiameter$. One is $\{e_{14},-e_{14}\}$. In the other,
        one vertex is tight on rows \FourteenSecondPairRows{} of
        Table~\ref{tab:polytope}, and the other is tight on the complementary $14$ rows."""
    require(len(prop) == 1 and prop[0].split() == expected.split(),
            "the diameter proposition differs from the reviewed text")
    check(sources, "Diam14Core.lean",
          "def secondRows : List Nat := [" + ",".join(map(str, rows)) + "]",
          """structure DiameterConclusion : Prop where
             diameter : (GeoTable.graph P).diam = 15
             count : (GeoTable.farthestPairs (GeoTable.graph P)).ncard = 2
             pairs : ∃ x y : P.extremePoints ℝ,
               (∀ r : Fin 28, rowEval r x = 1 ↔ r.val + 1 ∈ secondRows) ∧
               (∀ r : Fin 28, rowEval r y = 1 ↔ r.val + 1 ∉ secondRows) ∧
               GeoTable.farthestPairs (GeoTable.graph P) = {s(⟨e14,e14_extreme⟩, ⟨-e14,neg_e14_extreme⟩), s(x,y)}""")


def main():
    layouts = [(ROOT / "lean/polytope-proofs", ROOT / "build/main.tex"),
               (ROOT / "lean/three-axioms/polytope-proofs", ROOT / "paper/hirsch.tex")]
    present = [(lean, paper) for lean, paper in layouts if lean.exists() or paper.exists()]
    require(len(present) == 1, "expected one result-folder layout")
    lean, paper = present[0]
    sources = reviewed_sources(lean)
    check_polytopes(sources)
    check_prismatoids(sources)
    check_second_pair(sources, paper)
    print("PASS: the Lean matrices, points and second pair are those of the certificates and of Proposition 4")


if __name__ == "__main__":
    try:
        main()
    except (ValueError, OSError, ZeroDivisionError) as error:
        sys.exit(f"FAIL: {error}")
