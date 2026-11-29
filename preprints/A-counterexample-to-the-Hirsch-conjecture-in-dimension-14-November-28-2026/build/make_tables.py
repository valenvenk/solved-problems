#!/usr/bin/env python3
"""Generate the certificate tables and numerical macros of the paper.

usage (from this directory):  python3 -B make_tables.py

It writes the directory tables/: points19.tex, points20.tex, lifts.tex,
lifts20.tex, polytope14.tex, polytope15.tex, numbers.tex, and the command
listings commands.tex and command_example.tex. It does not compute the
search settings and counts of the section on the searches: the search
program is not among these files.

The numbers come from the exact judges in ../verify/ (run as programs) and
from the builder ../search/lift/build.py. About 8 minutes.
Standard library only.
"""
import json
import re
import subprocess
import sys
import tempfile
from decimal import ROUND_HALF_EVEN, Decimal
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent
VERIFY = ROOT / "verify"
CERTS = ROOT / "certs"
OUT = HERE / "tables"
OUT.mkdir(exist_ok=True)
sys.path.insert(0, str(ROOT / "search" / "lift"))
import build  # noqa: E402  (the builder of the lifting steps)


def run(*args):
    result = subprocess.run([sys.executable, "-B", *map(str, args)], capture_output=True, text=True)
    if result.returncode != 0:
        raise SystemExit(f"FAILED: {' '.join(map(str, args))}\n{result.stdout}{result.stderr}")
    return result.stdout


def thousands(n):
    return f"{n:,}".replace(",", "{,}")


def data_rows(path):
    return [line.split() for line in Path(path).read_text().splitlines()
            if line.strip() and not line.startswith("#")]


def write_rows(path, rows):
    Path(path).write_text("\n".join(" ".join(map(str, r)) for r in rows) + "\n")


def facet_types(facets, upper):
    """Count the facets by (vertices in the upper base, vertices in the lower base). Rows are one-based."""
    types = {}
    for facet in facets:
        plus = sum(1 for v in facet if v <= upper)
        types[(plus, len(facet) - plus)] = types.get((plus, len(facet) - plus), 0) + 1
    return types


def incidence_pattern(facets, upper):
    """The reduced incidence pattern of Matschke, Santos and Weibel (Definition 2.2), from the facets.

    In the language of the prismatoid: there is an arrow from the upper vertex p to the lower vertex q
    when a facet of type (4,1) contains both, and an arrow from q to p when a facet of type (1,4)
    contains both. A node is in the reduced pattern when an arrow ends in it. Returns the pairs (p, q)
    with arrows in both directions, the nodes of the reduced pattern in each base, and the arrows
    between nodes of the reduced pattern."""
    down, up = set(), set()
    for facet in facets:
        top = [v for v in facet if v <= upper]
        bottom = [v for v in facet if v > upper]
        if (len(top), len(bottom)) == (4, 1):
            down.update((p, bottom[0]) for p in top)
        if (len(top), len(bottom)) == (1, 4):
            up.update((q, top[0]) for q in bottom)
    cycles = sorted((p, q) for (p, q) in down if (q, p) in up)
    upper_nodes = sorted({p for (q, p) in up})
    lower_nodes = sorted({q for (p, q) in down})
    arrows = sorted((a, b) for (a, b) in down | up if a in upper_nodes + lower_nodes and b in upper_nodes + lower_nodes)
    return cycles, upper_nodes, lower_nodes, arrows


def is_santos_pattern(upper_nodes, lower_nodes, arrows):
    """True when the reduced pattern is the one of Santos's example as described by Matschke, Santos and
    Weibel after Proposition 2.3: four nodes in each base, in pairs A, B, C, D, with the sixteen arrows
    A -> B, B -> C, C -> D, D -> A (A and C in one base, B and D in the other)."""
    if len(upper_nodes) != 4 or len(lower_nodes) != 4 or len(arrows) != 16:
        return False
    out = {v: frozenset(b for (a, b) in arrows if a == v) for v in upper_nodes + lower_nodes}
    if any(len(t) != 2 for t in out.values()):
        return False
    classes = {}
    for v, t in out.items():
        classes.setdefault(t, set()).add(v)
    if len(classes) != 4 or any(len(c) != 2 for c in classes.values()):
        return False
    # the out-neighbourhood of each class must be a class, and following it four times must return
    pairs = {frozenset(c): frozenset(t) for t, c in classes.items()}
    start = next(iter(pairs))
    seen, cur = [], start
    for _ in range(4):
        if cur not in pairs:
            return False
        seen.append(cur)
        cur = pairs[cur]
    return cur == start and len(set(seen)) == 4


def measure_width(path, vertices):
    """The width of a 5-prismatoid given by rows 'x1 x2 x3 x4 height', by the exact judge in control mode."""
    for width in (6, 5, 4, 3):
        result = subprocess.run([sys.executable, "-B", str(VERIFY / "verify_polytope15.py"), str(path), "--legacy",
                                 "--control-width", str(width)], capture_output=True, text=True)
        if result.returncode == 0 and f"{vertices} vertices" in result.stdout and f"width {width}" in result.stdout:
            return width
    raise SystemExit(f"no width between 3 and 6 for {path}")


def deletion_paths(path, vertices):
    """Paths of length five after each deletion of one row, from ../search/links_exact.py (exact)."""
    out = run(ROOT / "search" / "links_exact.py", path)
    assert f"{vertices} points, 0 paths of length 5" in out, out
    assert f"both counts agree in all {vertices + 1} configurations; no link has exactly two type changes" in out, out
    m = re.search(r"after the deletion of row 1, 2, \.\.\.: ([0-9 ]+)", out)
    counts = [int(x) for x in m.group(1).split()]
    assert len(counts) == vertices
    return counts


def facet_two_cycles(facets, upper):
    """The pairs (F, G): F a facet of the upper base, G a facet of the lower base, such that the lateral
    facet through F has its lower vertex in G and the lateral facet through G has its upper vertex in F.
    This is the graph of Davies et al., Remark 2.6, with the facet-vertex maps of their Section 2.4."""
    phi_plus, phi_minus = {}, {}
    for facet in facets:
        top = tuple(v for v in facet if v <= upper)
        bottom = tuple(v for v in facet if v > upper)
        if (len(top), len(bottom)) == (4, 1):
            assert top not in phi_plus
            phi_plus[top] = bottom[0]
        if (len(top), len(bottom)) == (1, 4):
            assert bottom not in phi_minus
            phi_minus[bottom] = top[0]
    return sorted((F, G) for F, q in phi_plus.items() for G, p in phi_minus.items() if q in G and p in F)


def all_pairs(facets_file):
    """The output of ../verify/check_diameter.py: vertices, edges, pairs, the count at each distance, the diameter,
    the pairs at the largest distance (as two lists of tight rows) and whether e_d, -e_d is one of them."""
    out = run(VERIFY / "check_diameter.py", facets_file)
    assert out.rstrip().endswith("PASS"), out
    m = re.search(r"vertices (\d+), each on exactly (\d+) of the hyperplanes; edges (\d+)", out)
    result = {"vertices": int(m.group(1)), "edges": int(m.group(3))}
    result["pairs"] = int(re.search(r"pairs of different vertices: (\d+)", out).group(1))
    result["by_distance"] = [int(x.split(":")[1]) for x in re.search(r"pairs by distance: ([0-9: ]+)", out).group(1).split()]
    m = re.search(r"diameter (\d+), attained by (\d+) pair", out)
    result["diameter"], result["far"] = int(m.group(1)), int(m.group(2))
    result["poles_far"] = "the pair e_d, -e_d is at the largest distance" in out
    result["layers"] = re.search(r"layer sizes from e_d: ([0-9 ]+)", out).group(1).split()
    result["far_rows"] = [[list(map(int, side.replace("rows", "").split())) for side in line.split(":", 1)[1].split("|")]
                          for line in out.splitlines() if line.startswith("  pair:")]
    assert len(result["far_rows"]) == result["far"] and sum(result["by_distance"]) == result["pairs"]
    assert result["pairs"] == result["vertices"] * (result["vertices"] - 1) // 2
    assert len(result["by_distance"]) == result["diameter"] and result["by_distance"][0] == result["edges"]
    # walks of d edges between the poles: the vertices reached when every edge gains a row of the far pole
    for key, a, b in (("gain_from_minus", "-e_d", "e_d"), ("gain_from_plus", "e_d", "-e_d")):
        m = re.search(rf"walks from {re.escape(a)} increasing tight-row overlap with {re.escape(b)} at each edge reach ([0-9 ]+) vertices", out)
        result[key] = list(map(int, m.group(1).split()))
        assert result[key][0] == 1 and result[key][-1] == 0 and 0 not in result[key][:-1]
    m = re.search(r"^(no|a) walk of (\d+) edges joins e_d and -e_d$", out, re.M)
    result["no_short_walk"] = m.group(1) == "no"
    assert result["no_short_walk"] == (len(result["gain_from_minus"]) - 1 <= int(m.group(2)))
    return result


def gaining_walk(out, d, rows):
    """The shortest walk that check_polar15.py prints (from e_d to -e_d), read backwards: from -e_d to e_d.
    Returns the exchanges (leave, enter) and the edges that do not gain a row of e_d."""
    m = re.search(r"Active inequality exchanges \(leave, enter\), one-based: (.*)", out)
    forward = [tuple(map(int, pair)) for pair in re.findall(r"\((\d+), (\d+)\)", m.group(1))]
    top = {i + 1 for i, r in enumerate(rows) if r[d - 1] == 1}
    tight = set(top)
    for leave, enter in forward:                      # replay from e_d
        assert leave in tight and enter not in tight
        tight = tight - {leave} | {enter}
    assert tight == set(range(1, 2 * d + 1)) - top    # it ends at -e_d
    backward = [(enter, leave) for leave, enter in reversed(forward)]
    idle = [(k, leave, enter) for k, (leave, enter) in enumerate(backward, 1) if not (leave not in top and enter in top)]
    return backward, idle


numbers = {}

# --- the 19-vertex prismatoid ---------------------------------------------------
# Table 1 is the start of the builder: the search output on the grid 1/3293, times 3293, centred.
search19 = CERTS / "spark_prismatoid19.txt"
start = build.read_start(search19, "spark19")
assert len(start) == 19 and all(len(p) == 5 for p in start)
assert [p[4] for p in start] == [1] * 10 + [-1] * 9
assert [list(map(int, r)) for r in data_rows(CERTS / "prismatoid19.txt")] == [list(p) for p in start], \
    "certs/prismatoid19.txt is not Table 1"
numbers["NineteenGrid"] = 3293
numbers["NineteenMaxCoordinate"] = max(abs(x) for p in start for x in p[:4])
with open(OUT / "points19.tex", "w") as f:
    f.write("% made by make_tables.py: build.read_start(certs/spark_prismatoid19.txt, 'spark19')\n")
    f.write("\\begin{tabular}{rrrrrr@{\\qquad}rrrrrr}\n\\toprule\n")
    f.write(" & $x_1$ & $x_2$ & $x_3$ & $x_4$ & $x_5$ &  & $x_1$ & $x_2$ & $x_3$ & $x_4$ & $x_5$ \\\\\n\\midrule\n")
    for i in range(10):
        cells = [str(i + 1)] + [f"${v}$" for v in start[i]]
        cells += [str(i + 11)] + [f"${v}$" for v in start[i + 10]] if i + 10 < 19 else [""] * 6
        f.write(" & ".join(cells) + " \\\\\n")
    f.write("\\bottomrule\n\\end{tabular}\n")

with tempfile.TemporaryDirectory() as tmp:
    tmp = Path(tmp)
    table1 = tmp / "table1.txt"
    write_rows(table1, start)

    out = run(VERIFY / "spark_check_width.py", table1, 19)
    m = re.search(r"PASS 19 vertices \(10\+9\), f-vector \[([0-9, ]+)\], width 6", out)
    assert m, out
    fvec = [int(x) for x in m.group(1).split(",")]
    numbers["NineteenfVector"] = "(" + ", ".join(map(str, fvec)) + ")"
    numbers["NineteenFacets"], numbers["NineteenRidges"] = fvec[4], fvec[3]
    assert run(VERIFY / "verify_prismatoid.py", table1, 19).startswith(
        f"ACCEPT 19 vertices, {fvec[4]} facets, width 6")
    out = run(VERIFY / "verify_prismatoid_c.py", table1, 19)
    m = re.search(r"ACCEPT 19 vertices \(10\+9\), base facets (\d+)\+(\d+), overlay (\d+) rays and (\d+) edges, "
                  r"fan distance 4, width 6", out)
    assert m, out
    numbers["NineteenBaseFacetsPlus"], numbers["NineteenBaseFacetsMinus"] = int(m.group(1)), int(m.group(2))
    data = json.loads(run(VERIFY / "verify_prismatoid_b.py", table1, 19))
    assert data["vertices"] == 19 and len(data["facets"]) == fvec[4] and data["width"] == 6
    assert data["ridge_count"] == fvec[3]
    facets19 = sorted(sorted(facet) for facet in data["facets"])
    types = facet_types(facets19, 10)
    assert types.pop((10, 0)) == 1 and types.pop((0, 9)) == 1
    assert set(types) == {(4, 1), (3, 2), (2, 3), (1, 4)}, types          # every lateral facet is a simplex
    numbers["NineteenLateral"] = sum(types.values())
    assert numbers["NineteenLateral"] == int(m.group(3))
    for (a, b), count in types.items():
        numbers["NineteenType" + "ABCD"[4 - a]] = count      # A = (4,1), B = (3,2), C = (2,3), D = (1,4)
    assert numbers["NineteenTypeA"] == numbers["NineteenBaseFacetsPlus"]
    assert numbers["NineteenTypeD"] == numbers["NineteenBaseFacetsMinus"]
    numbers["NineteenFacetLayers"] = ",\\ ".join(map(str, data["distance_layers"]))
    assert len(data["distance_layers"]) == 7 and sum(data["distance_layers"]) == fvec[4]

    # the search output itself has the same facets, vertex set by vertex set
    data = json.loads(run(VERIFY / "verify_prismatoid_b.py", search19, 19))
    assert sorted(sorted(facet) for facet in data["facets"]) == facets19, "the facets of Table 1 differ from the search output"

    # the test of Matschke, Santos and Weibel: no pair with arrows in both directions
    cycles, upper_nodes, lower_nodes, arrows = incidence_pattern(facets19, 10)
    assert cycles == [], cycles
    numbers["NineteenTwoCycles"] = len(cycles)
    numbers["NineteenPatternUpper"], numbers["NineteenPatternLower"] = len(upper_nodes), len(lower_nodes)
    numbers["NineteenPatternUpperRows"] = ", ".join(map(str, upper_nodes))
    numbers["NineteenPatternLowerRows"] = ", ".join(map(str, lower_nodes))
    numbers["NineteenPatternArrows"] = len(arrows)
    numbers["NineteenPatternIsSantos"] = "yes" if is_santos_pattern(upper_nodes, lower_nodes, arrows) else "no"
    assert numbers["NineteenPatternIsSantos"] == "yes"       # the text says so
    assert facet_two_cycles(facets19, 10) == []

    # the number of paths of length five after each deletion of one vertex
    counts = deletion_paths(table1, 19)
    numbers["NineteenDeletionMinPaths"] = min(counts)
    numbers["NineteenDeletionMinRows"] = " and ".join(str(i + 1) for i, c in enumerate(counts) if c == min(counts))
    numbers["NineteenDeletionMaxPaths"] = max(counts)

    # every deletion of one vertex has width 5 (exact judge in control mode)
    for skip in range(19):
        path = tmp / "del.txt"
        write_rows(path, [p for i, p in enumerate(start) if i != skip])
        out = run(VERIFY / "verify_polytope15.py", path, "--legacy", "--control-width", 5)
        assert "18 vertices" in out and "width 5" in out, out
    numbers["NineteenDeletionWidth"] = 5

    # the search output rounded to k decimals: the width for k = 2, 3, 4, 5
    raw = data_rows(search19)
    for k, name in ((2, "Two"), (3, "Three"), (4, "Four"), (5, "Five")):
        path = tmp / f"round{k}.txt"
        unit = Decimal(1).scaleb(-k)
        rounded = [[str(Decimal(x).quantize(unit, rounding=ROUND_HALF_EVEN)) for x in r[:4]] + [r[4]] for r in raw]
        write_rows(path, rounded)
        if k == 5:
            assert rounded == data_rows(CERTS / "spark_prismatoid19_rounded.txt"), "certs/spark_prismatoid19_rounded.txt differs"
        numbers[f"Nineteen{name}DecimalsWidth"] = measure_width(path, 19)

# --- the tower of lifts from the 19-vertex prismatoid ---------------------------------
recipe = build.RECIPES["spark19"]
tower = [start]
for step in recipe:
    tower.append(build.lift(tower[-1], *step))
lines = []
with tempfile.TemporaryDirectory() as tmp:
    for level, points in enumerate(tower):
        d = len(points[0])            # the coordinates of a point include the height
        path = Path(tmp) / f"d{d}.txt"
        build.write_points(path, points)
        if d < 14:
            out = run(VERIFY / "verify_polytope15.py", path, "--control-width", d + 1)
        else:
            out = run(VERIFY / "verify_polytope15.py", "--dimension", 14, path)
            assert path.read_text() == (CERTS / "polytope14.txt").read_text(), "the tower does not end in the certificate"
        m = re.search(r"dimension (\d+), (\d+) vertices, (\d+) facets, width (\d+)", out)
        assert m and int(m.group(1)) == d and int(m.group(4)) == d + 1, out
        assert int(m.group(2)) == 19 + level
        text = "start" if level == 0 else "$(%d,\\ %d,\\ %d)$" % recipe[level - 1]
        lines.append(f"{d} & {m.group(2)} & {thousands(int(m.group(3)))} & {m.group(4)} & {text} \\\\")
        if d == 14:
            numbers["FourteenPrismatoidFacets"] = int(m.group(3))
numbers["FourteenLifts"] = len(recipe)
with open(OUT / "lifts.tex", "w") as f:
    f.write("% made by make_tables.py: build.py recipe 'spark19', judged by verify_polytope15.py\n")
    f.write("\\begin{tabular}{rrrrl}\n\\toprule\ndimension & vertices & facets & width & $(s,\\ m,\\ K)$ \\\\\n\\midrule\n")
    f.write("\n".join(lines) + "\n\\bottomrule\n\\end{tabular}\n")

# --- the polytope of dimension 14 -----------------------------------------------------
rows = [list(map(int, r)) for r in data_rows(CERTS / "polytope14_facets.txt")]
assert len(rows) == 28 and all(len(r) == 15 and r[14] == 1 for r in rows)
vertices = [list(map(int, r[:14])) for r in data_rows(CERTS / "polytope14.txt")]
assert [r[:14] for r in rows] == vertices, "the inequality rows are not the vertex rows"
assert sorted(r[13] for r in rows) == [-1] * 14 + [1] * 14, "14 rows must have last coordinate 1 and 14 rows -1"
numbers["FourteenMaxCoefficient"] = max(abs(x) for r in rows for x in r[:14])
with open(OUT / "polytope14.tex", "w") as f:
    f.write("% made by make_tables.py from certs/polytope14_facets.txt\n")
    f.write("\\begin{tabular}{r|" + "r" * 14 + "}\n\\toprule\n")
    f.write("$i$ & " + " & ".join(f"$p_{{i,{j}}}$" for j in range(1, 15)) + " \\\\\n\\midrule\n")
    for i, r in enumerate(rows, 1):
        f.write(f"{i} & " + " & ".join(f"${x}$" for x in r[:14]) + " \\\\\n")
    f.write("\\bottomrule\n\\end{tabular}\n")

out = run(VERIFY / "check_polar15.py", "--dimension", 14, CERTS / "polytope14_facets.txt")
polar14 = out
m = re.search(r"POLAR (\d+) vertices, distance (\d+)\nBFS layer sizes ([0-9 ]+)", out)
assert m, out
numbers["FourteenVertices"], numbers["FourteenDistance"] = int(m.group(1)), int(m.group(2))
layers = m.group(3).split()
assert numbers["FourteenDistance"] == 15 and len(layers) == 16 and sum(map(int, layers)) == numbers["FourteenVertices"]
assert layers[0] == "1" and layers[-1] == "1"
numbers["FourteenLayers"] = ",\\ ".join(layers)
assert numbers["FourteenVertices"] == numbers["FourteenPrismatoidFacets"]
numbers["FourteenEdges"] = numbers["FourteenVertices"] * 14 // 2          # the polytope is simple
out = run(VERIFY / "verify_simplicial_width.py", CERTS / "polytope14.txt", 15)
m = re.search(r"(\d+) facets \(all simplices\), (\d+) ridges, width (\d+)", out)
assert m and int(m.group(1)) == numbers["FourteenVertices"] and int(m.group(2)) == numbers["FourteenEdges"] \
    and m.group(3) == "15", out

# every pair of vertices: the exact diameter and the pairs that attain it
ap = all_pairs(CERTS / "polytope14_facets.txt")
assert ap["vertices"] == numbers["FourteenVertices"] and ap["edges"] == numbers["FourteenEdges"]
assert ap["diameter"] == numbers["FourteenDistance"] and ap["poles_far"]
assert ap["layers"] == layers, "check_diameter.py and check_polar15.py give different layers"
numbers["FourteenPairs"] = ap["pairs"]
numbers["FourteenDiameter"] = ap["diameter"]
numbers["FourteenDiameterPairs"] = ap["far"]
assert ap["far"] == 2                                       # the text says "exactly two pairs"
top14 = [i + 1 for i, r in enumerate(rows) if r[13] == 1]
other = [pair for pair in ap["far_rows"] if top14 not in pair]
assert len(other) == 1 and sorted(other[0][0] + other[0][1]) == list(range(1, 29))
numbers["FourteenSecondPairRows"] = ",\\ ".join(map(str, other[0][0]))
numbers["FourteenSecondPairOtherRows"] = ",\\ ".join(map(str, other[0][1]))
numbers["FourteenPairsAtDistanceFourteen"] = ap["by_distance"][13]
# no walk of 14 edges joins the poles: the vertices reached from -e_14 when every edge gains a row of e_14
assert ap["no_short_walk"]
levels = ap["gain_from_minus"][:-1]
numbers["FourteenGainLevels"] = ",\\ ".join(map(str, levels))
numbers["FourteenGainLast"] = len(levels) - 1                 # the last number of edges with a vertex
numbers["FourteenGainEnd"] = len(levels)                      # after this many edges no vertex is left
numbers["FourteenGainVertices"] = sum(levels)
numbers["FourteenGainLastOther"] = len(ap["gain_from_plus"]) - 2    # the same from e_14
walk, idle = gaining_walk(polar14, 14, rows)
assert len(walk) == numbers["FourteenDistance"] == 15 and len(idle) == 1, (walk, idle)
numbers["FourteenWalk"] = ",\\ ".join("(%d,%d)" % pair for pair in walk)
numbers["FourteenWalkIdleEdge"], numbers["FourteenWalkIdleLeave"], numbers["FourteenWalkIdleEnter"] = idle[0]
assert rows[idle[0][1] - 1][13] == 1 and rows[idle[0][2] - 1][13] == 1      # both are rows of e_14

# the second polytope of dimension 14 (another lifting sequence from the same prismatoid)
second = [list(map(int, r)) for r in data_rows(CERTS / "polytope14_second_facets.txt")]
assert len(second) == 28 and all(len(r) == 15 and r[14] == 1 for r in second)
# Replay the nine recorded choices on the five-decimal input. The final
# certificate scales the horizontal coordinates by 14 and centres each base.
rounded19 = data_rows(CERTS / "spark_prismatoid19_rounded.txt")
lifted = [[int(Decimal(x) * 100_000) for x in row[:4]] + [int(row[4])] for row in rounded19]
for split, moved in ((15, 8), (16, 2), (4, 12), (8, 21), (22, 17), (13, 1), (3, 14), (17, 3), (18, 6)):
    lifted = build.lift(lifted, split, moved, 4096)
base_sums = {}
for height in (1, -1):
    base = [p[:-1] for p in lifted if p[-1] == height]
    assert len(base) == 14
    base_sums[height] = list(map(sum, zip(*base)))
centred = [[14 * x - s for x, s in zip(p[:-1], base_sums[p[-1]])] + [p[-1]] for p in lifted]
assert [p + [p[-1]] for p in centred] == [list(map(int, r)) for r in data_rows(CERTS / "polytope14_second.txt")]
assert [p + [1] for p in centred] == second, "second lift does not give the polar inequalities"
numbers["FourteenSecondMaxCoefficient"] = max(abs(x) for r in second for x in r[:14])
out = run(VERIFY / "check_polar15.py", "--dimension", 14, CERTS / "polytope14_second_facets.txt")
numbers["FourteenSecondVertices"] = int(re.search(r"POLAR (\d+) vertices, distance 15\n", out).group(1))
ap = all_pairs(CERTS / "polytope14_second_facets.txt")
assert ap["vertices"] == numbers["FourteenSecondVertices"] and ap["diameter"] == 15 and ap["poles_far"]
numbers["FourteenSecondDiameterPairs"] = ap["far"]
assert ap["far"] == 1                                       # the text says "only by this pair"

# --- the 20-vertex prismatoid ---------------------------------------------------------
rows20 = data_rows(CERTS / "prismatoid20.txt")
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
numbers["TwentyfVector"] = "(" + ", ".join(map(str, fvec)) + ")"
numbers["TwentyFacets"], numbers["TwentyRidges"] = fvec[4], fvec[3]
assert run(VERIFY / "verify_prismatoid.py", CERTS / "prismatoid20.txt", 20).startswith(
    f"ACCEPT 20 vertices, {fvec[4]} facets, width 6")
assert "width 6" in run(VERIFY / "verify_prismatoid_c.py", CERTS / "prismatoid20.txt", 20)
data = json.loads(run(VERIFY / "verify_prismatoid_b.py", CERTS / "prismatoid20.txt", 20))
assert data["vertices"] == 20 and len(data["facets"]) == fvec[4] and data["width"] == 6
facets20 = sorted(sorted(facet) for facet in data["facets"])
types = facet_types(facets20, 10)
assert types.pop((10, 0)) == 1 and types.pop((0, 10)) == 1
assert set(types) == {(4, 1), (3, 2), (2, 3), (1, 4)}, types
numbers["TwentyLateral"] = sum(types.values())
for (a, b), count in types.items():
    numbers["TwentyType" + "ABCD"[4 - a]] = count
cycles, upper_nodes, lower_nodes, arrows = incidence_pattern(facets20, 10)
assert len(cycles) == 1, cycles
numbers["TwentyTwoCycleUpper"], numbers["TwentyTwoCycleLower"] = cycles[0]
numbers["TwentyPatternUpper"], numbers["TwentyPatternLower"] = len(upper_nodes), len(lower_nodes)
numbers["TwentyPatternArrows"] = len(arrows)
pairs = facet_two_cycles(facets20, 10)
assert pairs and all(cycles[0][0] in F and cycles[0][1] in G for F, G in pairs), pairs
lower_facets = sorted({G for F, G in pairs})
assert len(lower_facets) == 1, pairs                       # the text names one facet of the lower base
numbers["TwentyFacetTwoCycles"] = len(pairs)
numbers["TwentyTwoCycleLowerFacet"] = ", ".join(map(str, lower_facets[0]))
sets = ["\\{" + ", ".join(map(str, F)) + "\\}" for F, G in pairs]
numbers["TwentyTwoCycleUpperFacets"] = ", ".join(sets[:-1]) + " and " + sets[-1]
counts = deletion_paths(CERTS / "prismatoid20.txt", 20)
assert min(counts) == 4 and [i + 1 for i, c in enumerate(counts) if c == 4] == [8, 19, 20], counts   # rows named in the text
numbers["TwentyDeletionMinPaths"] = min(counts)
counts = deletion_paths(CERTS / "spark_prismatoid20_flex28-a.txt", 20)
assert min(counts) == 4 and [i + 1 for i, c in enumerate(counts) if c == 4] == [8, 20], counts       # rows named in the text

with tempfile.TemporaryDirectory() as tmp:
    for skip in range(20):
        path = Path(tmp) / "del.txt"
        write_rows(path, [r for i, r in enumerate(rows20) if i != skip])
        out = run(VERIFY / "verify_polytope15.py", path, "--legacy", "--control-width", 5)
        assert "19 vertices" in out and "width 5" in out, out
numbers["TwentyDeletionWidth"] = 5

raw = data_rows(CERTS / "prismatoid20_raw.txt")
assert [[f"{Decimal(x):.4f}" for x in r[:4]] + [r[4]] for r in raw] == rows20, "the certificate is not the rounded raw file"
with tempfile.TemporaryDirectory() as tmp:
    path = Path(tmp) / "round3.txt"
    write_rows(path, [[f"{Decimal(x):.3f}" for x in r[:4]] + [r[4]] for r in raw])
    out = run(VERIFY / "verify_polytope15.py", path, "--legacy", "--control-width", 5)
    assert "20 vertices" in out and "width 5" in out, out
numbers["TwentyThreeDecimalsWidth"] = 5

out = run(VERIFY / "spark_check_width.py", CERTS / "spark_prismatoid20_flex28-a.txt", 20)
m = re.search(r"f-vector \[([0-9, ]+)\], width 6", out)
numbers["TwentySecondfVector"] = "(" + ", ".join(x.strip() for x in m.group(1).split(",")) + ")"

# --- the tower of lifts from the 20-vertex prismatoid ---------------------------------
from fractions import Fraction  # noqa: E402
from math import lcm  # noqa: E402
scales = {lcm(*(Fraction(r[j]).denominator for r in rows20)) for j in range(4)}
assert len(scales) == 1                                     # the text gives one scale for the four coordinates
numbers["TwentyScale"] = scales.pop()
start20 = build.read_start(CERTS / "prismatoid20.txt")
recipe20 = build.RECIPES["primary"]
tower = [start20]
for step in recipe20:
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
            assert path.read_text() == (CERTS / "polytope15.txt").read_text(), "the tower does not end in the certificate"
        m = re.search(r"dimension (\d+), (\d+) vertices, (\d+) facets, width (\d+)", out)
        assert m and int(m.group(1)) == d and int(m.group(4)) == d + 1, out
        assert int(m.group(2)) == 20 + level
        text = "start" if level == 0 else "$(%d,\\ %d,\\ %d)$" % recipe20[level - 1]
        lines.append(f"{d} & {m.group(2)} & {thousands(int(m.group(3)))} & {m.group(4)} & {text} \\\\")
        if d == 15:
            numbers["FifteenPrismatoidFacets"] = int(m.group(3))
numbers["FifteenLifts"] = len(recipe20)
with open(OUT / "lifts20.tex", "w") as f:
    f.write("% made by make_tables.py: build.py recipe 'primary', judged by verify_polytope15.py\n")
    f.write("\\begin{tabular}{rrrrl}\n\\toprule\ndimension & vertices & facets & width & $(s,\\ m,\\ K)$ \\\\\n\\midrule\n")
    f.write("\n".join(lines) + "\n\\bottomrule\n\\end{tabular}\n")

# --- the polytope of dimension 15 from the 20-vertex prismatoid -----------------------
rows15 = [list(map(int, r)) for r in data_rows(CERTS / "polytope15_facets.txt")]
assert len(rows15) == 30 and all(len(r) == 16 and r[15] == 1 for r in rows15)
vertices15 = [list(map(int, r[:15])) for r in data_rows(CERTS / "polytope15.txt")]
assert [r[:15] for r in rows15] == vertices15, "the inequality rows are not the vertex rows"
assert sorted(r[14] for r in rows15) == [-1] * 15 + [1] * 15
numbers["FifteenMaxCoefficient"] = max(abs(x) for r in rows15 for x in r[:15])
with open(OUT / "polytope15.tex", "w") as f:
    f.write("% made by make_tables.py from certs/polytope15_facets.txt\n")
    f.write("\\begin{tabular}{r|" + "r" * 15 + "}\n\\toprule\n")
    f.write("$i$ & " + " & ".join(f"$q_{{i,{j}}}$" for j in range(1, 16)) + " \\\\\n\\midrule\n")
    for i, r in enumerate(rows15, 1):
        f.write(f"{i} & " + " & ".join(f"${x}$" for x in r[:15]) + " \\\\\n")
    f.write("\\bottomrule\n\\end{tabular}\n")
out = run(VERIFY / "check_polar15.py", CERTS / "polytope15_facets.txt")
m = re.search(r"POLAR (\d+) vertices, distance (\d+)\nBFS layer sizes ([0-9 ]+)", out)
assert m, out
numbers["FifteenVertices"], numbers["FifteenDistance"] = int(m.group(1)), int(m.group(2))
assert numbers["FifteenDistance"] == 16
layers = m.group(3).split()
assert len(layers) == 17 and sum(map(int, layers)) == numbers["FifteenVertices"] and layers[0] == layers[-1] == "1"
numbers["FifteenLayers"] = ",\\ ".join(layers)
assert numbers["FifteenVertices"] == numbers["FifteenPrismatoidFacets"]
numbers["FifteenEdges"] = numbers["FifteenVertices"] * 15 // 2          # the polytope is simple
out = run(VERIFY / "verify_simplicial_width.py", CERTS / "polytope15.txt", 16)
m = re.search(r"(\d+) facets \(all simplices\), (\d+) ridges, width (\d+)", out)
assert m and int(m.group(1)) == numbers["FifteenVertices"] and int(m.group(2)) == numbers["FifteenEdges"] \
    and m.group(3) == "16", out
ap = all_pairs(CERTS / "polytope15_facets.txt")
assert ap["vertices"] == numbers["FifteenVertices"] and ap["edges"] == numbers["FifteenEdges"]
assert ap["diameter"] == numbers["FifteenDistance"] and ap["poles_far"]
assert ap["layers"] == layers, "check_diameter.py and check_polar15.py give different layers"
assert ap["far"] == 1                                       # the text says "the only pair"
numbers["FifteenPairs"] = ap["pairs"]
numbers["FifteenDiameter"] = ap["diameter"]
numbers["FifteenDiameterPairs"] = ap["far"]
assert ap["no_short_walk"]
numbers["FifteenGainLast"] = len(ap["gain_from_minus"]) - 2
numbers["FifteenGainVertices"] = sum(ap["gain_from_minus"])

# --- the commands of the section "Verification" and the lines that they print ----------
def tex_cmd(text, width=90):
    """A printed command. A command longer than one line of the listing is broken at a space with a
    shell continuation (\\brk prints a backslash and starts a new line), so that it can be copied and run."""
    if len(text) <= width:
        return tex_tt(text)
    cut = text.rindex(" ", 0, width - 2)
    return tex_tt(text[:cut]) + "\\brk " + tex_tt(text[cut + 1:])


def tex_tt(text):
    for a, b in (("\\", "\\textbackslash{}"), ("_", "\\_"), ("{", "\\{"), ("}", "\\}"), ("#", "\\#"), ("%", "\\%"),
                 ("&", "\\&"), ("$", "\\$")):
        text = text.replace(a, b)
    return text


def pick(*starts):
    return lambda lines: [line for line in lines if line.startswith(starts)]


HEAD = None          # an entry (HEAD, text) is a heading of the listing
DIAMETER = ("vertices", "pairs of", "diameter", "walks from -e_d", "no walk", "PASS")
DIAMETER_SHORT = ("diameter", "no walk", "PASS")
COMMANDS = [
    (HEAD, "The prismatoid $Q$ (Table~\\ref{tab:points19})"),
    ("verify/verify_prismatoid.py certs/prismatoid19.txt 19", pick("ACCEPT")),
    ("verify/verify_prismatoid_b.py --summary certs/prismatoid19.txt 19", pick("ACCEPT")),
    ("verify/verify_prismatoid_c.py certs/prismatoid19.txt 19", pick("ACCEPT")),
    ("verify/spark_check_width.py certs/prismatoid19.txt 19", pick("PASS")),
    (HEAD, "The search output behind Table~\\ref{tab:points19}, and the same output with five decimals"),
    ("verify/verify_prismatoid.py certs/spark_prismatoid19.txt 19", pick("ACCEPT")),
    ("verify/verify_prismatoid.py certs/spark_prismatoid19_rounded.txt 19", pick("ACCEPT")),
    (HEAD, "The prismatoid $Q_{20}$ (Table~\\ref{tab:points20}), its search output, and the second prismatoid "
           "with 20 vertices"),
    ("verify/verify_prismatoid.py certs/prismatoid20.txt 20", pick("ACCEPT")),
    ("verify/verify_prismatoid_b.py --summary certs/prismatoid20.txt 20", pick("ACCEPT")),
    ("verify/verify_prismatoid_c.py certs/prismatoid20.txt 20", pick("ACCEPT")),
    ("verify/spark_check_width.py certs/prismatoid20.txt 20", pick("PASS")),
    ("verify/verify_prismatoid.py certs/prismatoid20_raw.txt 20", pick("ACCEPT")),
    ("verify/spark_check_width.py certs/spark_prismatoid20_flex28-a.txt 20", pick("PASS")),
    (HEAD, "The incidence patterns (Section~\\ref{sec:patterns})"),
    ("verify/check_patterns.py", pick("19 rows", "20 rows")),
    (HEAD, "The polytope $P$ (Table~\\ref{tab:polytope}): its inequalities, then the prismatoid $Q'$"),
    ("verify/check_polar15.py --dimension 14 certs/polytope14_facets.txt", pick("POLAR", "Active")),
    ("verify/check_diameter.py certs/polytope14_facets.txt", pick(*DIAMETER)),
    ("verify/check_pole_walks.py --start minus certs/polytope14_facets.txt", pick("from -e_d:")),
    ("verify/verify_polytope15.py --dimension 14 certs/polytope14.txt", pick("ACCEPT")),
    ("verify/verify_simplicial_width.py certs/polytope14.txt 15", pick("ACCEPT")),
    (HEAD, "The second polytope of dimension 14 (end of Section~\\ref{sec:polytope})"),
    ("verify/check_polar15.py --dimension 14 certs/polytope14_second_facets.txt", pick("POLAR")),
    ("verify/check_diameter.py certs/polytope14_second_facets.txt", pick(*DIAMETER_SHORT)),
    ("verify/verify_polytope15.py --dimension 14 certs/polytope14_second.txt", pick("ACCEPT")),
    (HEAD, "The polytope $P_{15}$ (Table~\\ref{tab:polytope15})"),
    ("verify/check_polar15.py certs/polytope15_facets.txt", pick("POLAR")),
    ("verify/check_diameter.py certs/polytope15_facets.txt", pick(*DIAMETER_SHORT)),
    ("verify/verify_polytope15.py certs/polytope15.txt", pick("ACCEPT")),
    ("verify/verify_simplicial_width.py certs/polytope15.txt 16", pick("ACCEPT")),
    (HEAD, "Proposition~\\ref{prop:links}, and the example of dimension 6 (Section~\\ref{sec:search})"),
    ("search/links_exact.py certs/prismatoid19.txt certs/prismatoid20.txt certs/spark_prismatoid20_flex28-a.txt",
     pick("  both counts")),
    ("search/check_links.py", pick("the three counts")),
    ("verify/verify_polytope15.py certs/prismatoid21_dim6.txt --legacy --control-width 7", pick("CONTROL")),
    (HEAD, "The data of the Lean proofs are the data of the certificates"),
    ("verify/check_lean_data.py", pick("PASS")),
]
# The one command that Section "Verification" shows in the text; Appendix B has the whole list.
EXAMPLE = "verify/check_diameter.py certs/polytope14_facets.txt"
assert EXAMPLE in [command for command, _ in COMMANDS]
# The numbers are written first: the last command of the listing (verify/check_lean_data.py) reads
# tables/numbers.tex, and it must read the numbers of this run, not those of an earlier one.
with open(OUT / "numbers.tex", "w") as f:
    f.write("% made by make_tables.py; do not edit\n")
    for name, value in sorted(numbers.items()):
        text = thousands(value) if isinstance(value, int) else value
        f.write(f"\\newcommand{{\\{name}}}{{{text}}}\n")

# The listing is written after every command has run, so a failing command leaves the old listing in place.
listing = ["% made by make_tables.py: each command was run in the folder that holds certs/ and verify/\n"]
example = ["% made by make_tables.py: the block of commands.tex for the command shown in the text\n"]
for command, choose in COMMANDS:
    if command is HEAD:
        listing.append("\\cmdhead{" + choose + "}\n")
        continue
    result = subprocess.run([sys.executable, "-B", *command.split()], cwd=ROOT, capture_output=True, text=True)
    assert result.returncode == 0, command + "\n" + result.stdout + result.stderr
    shown = choose(result.stdout.splitlines())
    assert shown, command
    block = "\\cmd{" + tex_cmd("python3 " + command) + "}\n" + "".join("\\out{" + tex_tt(line) + "}\n" for line in shown)
    listing.append(block)
    if command == EXAMPLE:
        example.append(block)
(OUT / "commands.tex").write_text("".join(listing))
(OUT / "command_example.tex").write_text("".join(example))
print("wrote", ", ".join(sorted(p.name for p in OUT.iterdir())))
for name, value in sorted(numbers.items()):
    print(f"  {name} = {value}")
