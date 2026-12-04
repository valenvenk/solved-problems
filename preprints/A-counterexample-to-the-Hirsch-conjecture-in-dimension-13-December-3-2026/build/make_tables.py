#!/usr/bin/env python3
"""Generate the tables, the numbers and the command listing of the paper.

usage (from the folder that holds build/, certs/ and verify/):  python3 -B build/make_tables.py

It writes the directory tables/ next to this file: points18.tex, points19.tex, numbers.tex and commands.tex.
Every number of the paper that depends on the two point sets is a macro of numbers.tex. The numbers come from
the certificates and from the output of the exact checkers, which this script runs as programs. If a checker
does not accept, the script stops. About three minutes. Standard library only. If lrs is installed, the script
also runs it; if not, it keeps the lrs lines of the command listing as they are.
"""
import json
import re
import shutil
import subprocess
import sys
import tempfile
from fractions import Fraction
from math import comb
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent
VERIFY = ROOT / "verify"
CERTS = ROOT / "certs"
OUT = HERE / "tables"
OUT.mkdir(exist_ok=True)


def shown(path):
    """A file as the paper prints it: relative to the folder that holds certs/ and verify/."""
    return str(Path(path).resolve().relative_to(ROOT))


def run(*argv, want=0):
    result = subprocess.run([sys.executable, "-B", *map(str, argv)], capture_output=True, text=True)
    if result.returncode != want:
        raise SystemExit(f"FAILED (exit code {result.returncode}, expected {want}): {' '.join(map(str, argv))}\n"
                         f"{result.stdout}{result.stderr}")
    return result.stdout.strip().splitlines()


def thousands(n):
    return f"{n:,}".replace(",", "{,}")


def tex(text):
    for a, b in (("\\", "\\textbackslash{}"), ("_", "\\_"), ("{", "\\{"), ("}", "\\}"), ("#", "\\#"), ("%", "\\%"),
                 ("&", "\\&"), ("$", "\\$")):
        text = text.replace(a, b)
    return text


def labels(xs):
    return ", ".join(str(x) for x in xs)


macros = []
listing = ["% made by make_tables.py: each command was run in the folder that holds certs/ and verify/"]


def macro(name, value):
    macros.append(f"\\newcommand{{\\{name}}}{{{value}}}")


def record(heading, argv, lines, keep, want=0):
    """Add a command and the kept lines of its output to the listing."""
    if heading:
        listing.append(f"\\cmdhead{{{heading}}}")
    words = ["python3"] + [shown(a) if isinstance(a, Path) else str(a) for a in argv]
    listing.append("\\cmd{" + tex(" ".join(words)) + "}")
    for line in keep(lines):
        listing.append("\\out{" + tex(line) + "}")
    if want:
        listing.append("\\out{(exit code " + str(want) + ")}")


def example(tag, name, cert, polar, polar_option, heading):
    """All numbers of one example. tag: prefix of the macros; name: 'Eighteen' or 'Nineteen'."""
    data = json.loads(cert.read_text())
    points = [[Fraction(x) for x in row] for row in data["points"]]
    n = len(points)
    start, target = data["start"], data["target"]
    free = [i for i in range(n) if i not in start and i not in target]
    assert len(start) == len(target) == 5 and not set(start) & set(target)
    k = len(free)
    macro(name + "Points", n)
    macro(name + "Subsets", thousands(comb(n, 5)))
    macro(name + "Start", labels(start))
    macro(name + "Target", labels(target))
    macro(name + "Free", labels(free))
    macro(name + "Wedges", k)

    # Statement on the 5-polytope.
    judge = VERIFY / "verify_nonrevisiting.py"
    lines = run(judge, cert)
    m = re.fullmatch(rf"ACCEPT {n} points, (\d+) simplex facets, (\d+) ridges; the facets (\[[\d, ]+\]) and (\[[\d, ]+\]) are "
                     r"disjoint and no non-revisiting path joins them \((\d+) reachable states\)", lines[-1])
    assert m and json.loads(m.group(3)) == start and json.loads(m.group(4)) == target, lines[-1]
    facets, ridges, states = int(m.group(1)), int(m.group(2)), int(m.group(5))
    macro(name + "Facets", thousands(facets))
    macro(name + "Ridges", thousands(ridges))
    macro(name + "States", thousands(states))
    argv = [judge, cert, "--expect-facets", facets, "--expect-ridges", ridges, "--expect-states", states]
    record(heading, argv, run(*argv), lambda ls: ls[-1:])

    # Statement on the wedge polytope.
    judge = VERIFY / "verify_wedges.py"
    wedge = ",".join(map(str, free))
    lines = run(judge, cert, "--wedge", wedge)
    m1 = re.fullmatch(rf"points {n}, wedge labels \[[\d, ]+\]: dimension (\d+), inequalities (\d+), vertices (\d+), "
                      r"edges (\d+) \[[\d.]+ s\]", lines[0])
    m4 = re.fullmatch(r"distance between the poles: (\d+); Hirsch bound \(inequalities - dimension\): (\d+); "
                      r"eccentricity of the start pole: (\d+)", lines[3])
    assert m1 and m4 and lines[1] == "bounded True, simple True, every row a facet True, edges = d V / 2: True", lines
    dim, rows, vertices, edges = map(int, m1.groups())
    distance, bound, eccentricity = map(int, m4.groups())
    assert dim == 5 + k and rows == n + k and bound == rows - dim and distance > bound
    assert lines[-1] == f"ACCEPT dimension {dim}, {rows} facets, two vertices at distance {distance} > {bound}"
    macro(tag + "Dimension", dim)
    macro(tag + "Rows", rows)
    macro(tag + "Vertices", thousands(vertices))
    macro(tag + "Edges", thousands(edges))
    macro(tag + "Distance", distance)
    macro(tag + "Bound", bound)
    macro(tag + "Eccentricity", eccentricity)
    argv = [judge, cert, "--wedge", wedge, "--expect-vertices", vertices, "--expect-distance", distance]
    record(None, argv, run(*argv), lambda ls: ls[1:])          # the first line has a run time

    # One wedge fewer: the distance must not exceed the bound.
    fewer = ",".join(map(str, free[:-1]))
    lines = run(judge, cert, "--wedge", fewer, want=1)
    m = re.fullmatch(r"REJECT: distance (\d+), bound (\d+)", lines[-1])
    assert m and int(m.group(1)) <= int(m.group(2)), lines[-1]
    macro(tag + "FewerDistance", m.group(1))
    macro(tag + "FewerBound", m.group(2))
    record(None, [judge, cert, "--wedge", fewer], lines, lambda ls: ls[-1:], want=1)

    # The polar of the wedge polytope, with a program that shares no code with the two above.
    argv = [VERIFY / "verify_polytope15.py", polar, *polar_option]
    lines = run(*argv)
    assert re.search(rf"dimension {dim}, {rows} vertices, {vertices} facets, width {distance}$", lines[-1]), lines[-1]
    record(None, argv, lines, lambda ls: ls[-1:])
    return data, points, start, target, free


def points_table(path, points, start, target, form):
    rows = []
    for i, p in enumerate(points):
        role = "$S$" if i in start else "$T$" if i in target else "$E$"
        rows.append(f"${i}$ & {role} & " + " & ".join(f"${form(x)}$" for x in p) + " \\\\")
    # The closing rule is part of the file: a rule directly after \input of a table body is an error in TeX.
    Path(path).write_text("% made by make_tables.py from the certificate\n" + "\n".join(rows) + "\n\\bottomrule\n")


def integer(x):
    assert x.denominator == 1
    return str(x.numerator)


def nine_decimals(x):
    scaled = x * 10 ** 9
    assert scaled.denominator == 1, "a coordinate is not a decimal number with nine places"
    sign = "-" if scaled < 0 else ""
    digits = f"{abs(scaled.numerator):010d}"
    return f"{sign}{digits[:-9]}.{digits[-9:]}"


def relative_distance(points, i, j):
    """max |p_i - p_j| over max |coordinate|, as a mantissa and a decimal exponent (rounded up to one digit)."""
    gap = max(abs(a - b) for a, b in zip(points[i], points[j]))
    size = max(abs(x) for p in points for x in p)
    ratio, exponent = gap / size, 0
    while ratio < 1:
        ratio *= 10
        exponent -= 1
    mantissa = -(-ratio.numerator // ratio.denominator)        # ceiling
    if mantissa == 10:
        mantissa, exponent = 1, exponent + 1
    return f"{mantissa}\\cdot 10^{{{exponent}}}"


# The 18 points and dimension 13.
cert18 = CERTS / "zero18.json"
_, p18, s18, t18, e18 = example("Thirteen", "Eighteen", cert18, CERTS / "polar13_exact.txt", ["--control-width", "14"],
                                "Theorem~\\ref{thm:thirteen}: the 18 points and the polytope of dimension 13")
points_table(OUT / "points18.tex", p18, s18, t18, integer)
macro("EighteenDigits", max(len(str(abs(x.numerator))) for p in p18 for x in p))
macro("EighteenCloseA", relative_distance(p18, 0, 17))
macro("EighteenCloseB", relative_distance(p18, 1, 12))

# The explicit inequality file of the 13-polytope.
argv = [VERIFY / "verify_inequalities.py", CERTS / "wedge13.json", "--same-as", cert18, "--wedge", ",".join(map(str, e18)),
        "--affine", "--expect-vertices", 11968, "--expect-distance", 14]
lines = run(*argv)
assert lines[-3].endswith("the same vertices as sets of tight rows and the same poles: True"), lines[-3]
assert lines[-2] == "affinely equivalent to that wedge with matching rows: True", lines[-2]
record("The file of the 26 inequalities is the wedge polytope of Theorem~\\ref{thm:thirteen}", argv, lines, lambda ls: ls[-3:])

# The input file for lrs has the same 26 inequalities, row for row: "b -a" means b - a . z >= 0.
wedge13 = json.loads((CERTS / "wedge13.json").read_text())
ine = [line.split() for line in (CERTS / "polytope13.ine").read_text().splitlines()]
first = ine.index(["begin"]) + 2
assert ine[first - 1][:2] == ["26", "14"] and ine[first + 26] == ["end"]
assert all([int(x) for x in ine[first + k]] == [wedge13["rhs"][k]] + [-a for a in wedge13["lhs"][k]] for k in range(26))

# lrs, if it is installed: the vertex list of the 26 inequalities from outside software.
if shutil.which("lrs"):
    with tempfile.TemporaryDirectory() as tmp:
        ext = Path(tmp) / "polytope13.ext"
        done = subprocess.run(["lrs", str(CERTS / "polytope13.ine"), str(ext)], capture_output=True, text=True)
        if done.returncode != 0:
            raise SystemExit("lrs failed\n" + done.stdout + done.stderr)
        lines = run(VERIFY / "lrs_distance.py", ext, CERTS / "wedge13.json", "--expect-vertices", 11968, "--expect-distance", 14)
    assert len(lines) == 2 and lines[0].startswith("the list of lrs: 11968 points;") and \
        "all 26 rows are tight somewhere; 77792 edges; distance between the poles 14;" in lines[0], lines
    assert lines[1] == "ACCEPT dimension 13, 26 facets, two vertices at distance 14 > 13", lines[1]
    listing.append("\\cmdhead{The same 26 inequalities with \\texttt{lrs}}")
    listing.append("\\cmd{" + tex("lrs certs/polytope13.ine polytope13.ext") + "}")
    listing.append("\\cmd{" + tex("python3 verify/lrs_distance.py polytope13.ext certs/wedge13.json --expect-vertices 11968 --expect-distance 14") + "}")
    for line in lines:
        listing.append("\\out{" + tex(line) + "}")
else:
    old = (OUT / "commands.tex").read_text() if (OUT / "commands.tex").exists() else ""
    block = re.search(r"\\cmdhead\{The same 26 inequalities with .*?(?=\\cmdhead|\Z)", old, flags=re.S)
    if not block:
        raise SystemExit("lrs is not installed, and tables/commands.tex has no earlier lrs block to keep")
    listing.extend(block.group(0).rstrip("\n").split("\n"))
    print("lrs is not installed: the lrs block of tables/commands.tex is kept as it was")

# The 19 points and dimension 14.
cert19 = CERTS / "zero19.json"
_, p19, s19, t19, e19 = example("Fourteen", "Nineteen", cert19, CERTS / "polar14_exact.txt", ["--dimension", "14"],
                                "Theorem~\\ref{thm:fourteen}: the 19 points and the polytope of dimension 14")
points_table(OUT / "points19.tex", p19, s19, t19, nine_decimals)

(OUT / "numbers.tex").write_text("% made by make_tables.py from the certificates and the output of the checkers\n"
                                 + "\n".join(macros) + "\n")
(OUT / "commands.tex").write_text("\n".join(listing) + "\n")
print(f"tables written to {OUT}: points18.tex, points19.tex, numbers.tex ({len(macros)} numbers), commands.tex")
