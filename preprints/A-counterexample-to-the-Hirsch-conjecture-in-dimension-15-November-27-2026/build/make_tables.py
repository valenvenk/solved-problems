#!/usr/bin/env python3
"""Make every table and every computed number of the paper from the certificates.

usage (from this directory):  python3 -B make_tables.py

It writes tables/points20.tex, tables/polytope15.tex, tables/lifts.tex and
tables/numbers.tex. The paper takes its numbers from these files, so that no
computed number is typed by hand (AGENTS.md, "Publication").

The numbers come from the exact judges in ../verify/ (run as programs) and
from the builder ../search/lift/build.py. About 2 minutes.
Standard library only.
"""
import json
import re
import subprocess
import sys
import tempfile
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent
VERIFY = ROOT / "verify"
CERTS = ROOT / "certs"
OUT = HERE / "tables"
OUT.mkdir(exist_ok=True)
sys.path.insert(0, str(ROOT / "search" / "lift"))
import build  # noqa: E402  (the builder of the lifting steps, by Codex)


def run(*args):
    result = subprocess.run([sys.executable, "-B", *map(str, args)], capture_output=True, text=True)
    if result.returncode != 0:
        raise SystemExit(f"FAILED: {' '.join(map(str, args))}\n{result.stdout}{result.stderr}")
    return result.stdout


def thousands(n):
    return f"{n:,}".replace(",", "{,}")


numbers = {}

# --- the 20-vertex prismatoid ------------------------------------------------
rows20 = [line.split() for line in (CERTS / "prismatoid20.txt").read_text().splitlines()
          if line.strip() and not line.startswith("#")]
assert len(rows20) == 20 and all(len(r) == 5 for r in rows20)
with open(OUT / "points20.tex", "w") as f:
    f.write("% made by make_tables.py from certs/prismatoid20.txt\n")
    f.write("\\begin{tabular}{rrrrrr@{\\qquad}rrrrrr}\n\\toprule\n")
    f.write(" & $x_1$ & $x_2$ & $x_3$ & $x_4$ & $x_5$ &  & $x_1$ & $x_2$ & $x_3$ & $x_4$ & $x_5$ \\\\\n\\midrule\n")
    for i in range(10):
        left, right = rows20[i], rows20[i + 10]
        cells = [str(i + 1)] + [f"${v}$" for v in left] + [str(i + 11)] + [f"${v}$" for v in right]
        f.write(" & ".join(cells) + " \\\\\n")
    f.write("\\bottomrule\n\\end{tabular}\n")

out = run(VERIFY / "spark_check_width.py", CERTS / "prismatoid20.txt", 20)
m = re.search(r"PASS 20 vertices \(10\+10\), f-vector \[([0-9, ]+)\], width 6", out)
assert m, out
fvec = [int(x) for x in m.group(1).split(",")]
numbers["QfVector"] = "(" + ", ".join(map(str, fvec)) + ")"
numbers["QFacets"], numbers["QRidges"] = fvec[4], fvec[3]
assert run(VERIFY / "verify_prismatoid.py", CERTS / "prismatoid20.txt", 20).startswith(
    f"ACCEPT 20 vertices, {fvec[4]} facets, width 6")
data = json.loads(run(VERIFY / "verify_prismatoid_b.py", CERTS / "prismatoid20.txt", 20))
assert data["vertices"] == 20 and len(data["facets"]) == fvec[4]
types = {}
for facet in data["facets"]:
    plus = sum(1 for v in facet if v <= 10)
    types[(plus, len(facet) - plus)] = types.get((plus, len(facet) - plus), 0) + 1
assert types.pop((10, 0)) == 1 and types.pop((0, 10)) == 1
assert set(types) == {(4, 1), (3, 2), (2, 3), (1, 4)}, types
numbers["QLateral"] = sum(types.values())
for (a, b), count in types.items():
    numbers["QType" + "ABCD"[4 - a]] = count          # A = (4,1), B = (3,2), C = (2,3), D = (1,4)

# every deletion of one vertex has width 5 (exact judge in control mode)
with tempfile.TemporaryDirectory() as tmp:
    for skip in range(20):
        path = Path(tmp) / "del.txt"
        path.write_text("\n".join(" ".join(r) for i, r in enumerate(rows20) if i != skip) + "\n")
        out = run(VERIFY / "verify_polytope15.py", path, "--legacy", "--control-width", 5)
        assert "19 vertices" in out and "width 5" in out, out
numbers["QDeletionWidth"] = 5

# the certificate is a rounding to four decimals of the search result; three decimals are not enough
raw = [line.split() for line in (CERTS / "prismatoid20_raw.txt").read_text().splitlines()
       if line.strip() and not line.startswith("#")]
assert [[f"{float(x):.4f}" for x in r[:4]] + [r[4]] for r in raw] == rows20, "the certificate is not the rounded raw file"
with tempfile.TemporaryDirectory() as tmp:
    path = Path(tmp) / "round3.txt"
    path.write_text("\n".join(" ".join([f"{float(x):.3f}" for x in r[:4]] + [r[4]]) for r in raw) + "\n")
    out = run(VERIFY / "verify_polytope15.py", path, "--legacy", "--control-width", 5)
    assert "20 vertices" in out and "width 5" in out, out
numbers["QThreeDecimalsWidth"] = 5

# the second example
out = run(VERIFY / "spark_check_width.py", CERTS / "spark_prismatoid20_flex28-a.txt", 20)
m = re.search(r"f-vector \[([0-9, ]+)\], width 6", out)
numbers["QSecondfVector"] = "(" + ", ".join(x.strip() for x in m.group(1).split(",")) + ")"

# --- the tower of lifts ----------------------------------------------------------
start = build.read_start(CERTS / "prismatoid20.txt")
tower = [start]
for step in build.RECIPES["primary"]:
    tower.append(build.lift(tower[-1], *step))
lines = []
with tempfile.TemporaryDirectory() as tmp:
    for level, points in enumerate(tower):
        d = len(points[0])            # the coordinates of a point include the height
        path = Path(tmp) / f"d{d}.txt"
        build.write_points(path, points)
        if d < 15:
            out = run(VERIFY / "verify_polytope15.py", path, "--control-width", d + 1)
        else:
            out = run(VERIFY / "verify_polytope15.py", path)
            assert path.read_text() == (CERTS / "codex_polytope15.txt").read_text(), "the tower does not end in the certificate"
        m = re.search(r"dimension (\d+), (\d+) vertices, (\d+) facets, width (\d+)", out)
        assert m and int(m.group(1)) == d and int(m.group(4)) == d + 1, out
        recipe = "start" if level == 0 else "$(%d,\\ %d,\\ %d)$" % build.RECIPES["primary"][level - 1]
        lines.append(f"{d} & {m.group(2)} & {thousands(int(m.group(3)))} & {m.group(4)} & {recipe} \\\\")
        if d == 15:
            numbers["PPrismatoidFacets"] = int(m.group(3))
with open(OUT / "lifts.tex", "w") as f:
    f.write("% made by make_tables.py: build.py recipe 'primary', judged by verify_polytope15.py\n")
    f.write("\\begin{tabular}{rrrrl}\n\\toprule\ndimension & vertices & facets & width & $(s,\\ m,\\ K)$ \\\\\n\\midrule\n")
    f.write("\n".join(lines) + "\n\\bottomrule\n\\end{tabular}\n")

# --- the polytope -----------------------------------------------------------------
rows = [list(map(int, line.split())) for line in (CERTS / "codex_polytope15_facets.txt").read_text().splitlines()
        if line.strip() and not line.startswith("#")]
assert len(rows) == 30 and all(len(r) == 16 and r[15] == 1 for r in rows)
vertices = [list(map(int, line.split()[:15])) for line in (CERTS / "codex_polytope15.txt").read_text().splitlines()
            if line.strip() and not line.startswith("#")]
assert [r[:15] for r in rows] == vertices, "the inequality rows are not the vertex rows"
numbers["PMaxCoefficient"] = max(abs(x) for r in rows for x in r[:15])
with open(OUT / "polytope15.tex", "w") as f:
    f.write("% made by make_tables.py from certs/codex_polytope15_facets.txt\n")
    f.write("\\begin{tabular}{r|" + "r" * 15 + "}\n\\toprule\n")
    f.write("$i$ & " + " & ".join(f"$p_{{i,{j}}}$" for j in range(1, 16)) + " \\\\\n\\midrule\n")
    for i, r in enumerate(rows, 1):
        f.write(f"{i} & " + " & ".join(f"${x}$" for x in r[:15]) + " \\\\\n")
    f.write("\\bottomrule\n\\end{tabular}\n")

out = run(VERIFY / "check_polar15.py", CERTS / "codex_polytope15_facets.txt")
m = re.search(r"POLAR (\d+) vertices, distance (\d+)\nBFS layer sizes ([0-9 ]+)", out)
assert m, out
numbers["PVertices"], numbers["PDistance"] = int(m.group(1)), int(m.group(2))
layers = m.group(3).split()
assert len(layers) == 17 and sum(map(int, layers)) == numbers["PVertices"]
numbers["PLayers"] = ",\\ ".join(layers)
assert numbers["PVertices"] == numbers["PPrismatoidFacets"]
numbers["PEdges"] = numbers["PVertices"] * 15 // 2          # the polytope is simple
out = run(VERIFY / "verify_simplicial_width.py", CERTS / "codex_polytope15.txt", 16)
m = re.search(r"(\d+) facets \(all simplices\), (\d+) ridges, width (\d+)", out)
assert m and int(m.group(1)) == numbers["PVertices"] and int(m.group(2)) == numbers["PEdges"] and m.group(3) == "16", out

out = run(VERIFY / "check_polar15.py", CERTS / "codex_polytope15_spark_facets.txt")
numbers["PSecondVertices"] = int(re.search(r"POLAR (\d+) vertices, distance 16", out).group(1))

with open(OUT / "numbers.tex", "w") as f:
    f.write("% made by make_tables.py; do not edit\n")
    for name, value in sorted(numbers.items()):
        text = thousands(value) if isinstance(value, int) else value
        f.write(f"\\newcommand{{\\{name}}}{{{text}}}\n")
print("wrote", ", ".join(sorted(p.name for p in OUT.iterdir())))
for name, value in sorted(numbers.items()):
    print(f"  {name} = {value}")
