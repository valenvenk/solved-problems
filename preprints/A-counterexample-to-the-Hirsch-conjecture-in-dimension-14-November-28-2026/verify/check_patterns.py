"""Check the two incidence patterns of the paper from base supporting normals.

For each tetrahedral base facet, its outward normal singles out a vertex of
the opposite base. Each vertex of the tetrahedron gives one arrow to that
vertex (MSW, Definition 2.2). No search or hull module is used.
"""

import argparse
from fractions import Fraction
from itertools import combinations
from math import lcm
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]


def require(condition, message):
    if not condition:
        raise ValueError(message)


def read_table19(path):
    text = path.read_text()
    require(text.count(r"\midrule") == 1 and text.count(r"\bottomrule") == 1,
            "expected one TeX data block")
    body, end, _ = text.split(r"\midrule")[1].partition(r"\bottomrule")
    require(end, "missing end of TeX data block")
    rows = {}
    for line in body.strip().splitlines():
        require(line.endswith(r"\\"), "malformed TeX coordinate row")
        fields = [field.strip().strip("$") for field in line[:-2].split("&")]
        require(len(fields) == 12, "expected two six-column blocks")
        for block in (fields[:6], fields[6:]):
            if not any(block):
                continue
            index, *point = map(int, block)
            require(index not in rows, f"duplicate row {index}")
            rows[index] = tuple(point)
    return rows


def read_certificate(path):
    rows = {}
    for line in path.read_text().splitlines():
        if line.strip() and not line.lstrip().startswith("#"):
            rows[len(rows) + 1] = tuple(map(Fraction, line.split()))
    return rows


def det3(a, b, c):
    return (a[0] * (b[1]*c[2] - b[2]*c[1])
            - a[1] * (b[0]*c[2] - b[2]*c[0])
            + a[2] * (b[0]*c[1] - b[1]*c[0]))


def facet_vertex_map(points, base, opposite):
    """Map all supporting base tetrahedra to their unique opposite maximizer."""
    pointers = {}
    for facet in combinations(base, 4):
        origin = points[facet[0]]
        directions = [tuple(x-y for x, y in zip(points[i], origin)) for i in facet[1:]]
        normal = [(-1)**j * det3(*(v[:j] + v[j+1:] for v in directions)) for j in range(4)]
        if not any(normal):
            continue
        scores = {i: sum(a*b for a, b in zip(normal, p)) for i, p in points.items()}
        offset = scores[facet[0]]
        low = min(scores[i] for i in base)
        high = max(scores[i] for i in base)
        if low == high or offset not in (low, high):
            continue
        require(sum(scores[i] == offset for i in base) == 4, f"nontetrahedral base facet at {facet}")
        extremum = max if offset == high else min
        best = extremum(scores[i] for i in opposite)
        targets = [i for i in opposite if scores[i] == best]
        require(len(targets) == 1, f"tied opposite vertices for {facet}")
        pointers[facet] = targets[0]
    require({i for facet in pointers for i in facet} == set(base), "missing extreme base vertex")
    return pointers


def pattern(rows, size):
    require(set(rows) == set(range(1, size + 1)), f"expected rows 1 through {size}")
    require(all(len(p) == 5 for p in rows.values()), "expected five coordinates per row")
    top = tuple(i for i in sorted(rows) if rows[i][4] == 1)
    bottom = tuple(i for i in sorted(rows) if rows[i][4] == -1)
    require(top == tuple(range(1, 11)) and bottom == tuple(range(11, size+1)),
            "unexpected heights or base labels")
    scale = lcm(*(x.denominator for point in rows.values() for x in point[:4]))
    points = {i: tuple(int(x*scale) for x in p[:4]) for i, p in rows.items()}
    above = facet_vertex_map(points, top, bottom)
    below = facet_vertex_map(points, bottom, top)
    arrows = {(p, q) for mapping in (above, below) for facet, q in mapping.items() for p in facet}
    cells = {q for _, q in arrows}
    # All heads survive; reduction removes arrows whose tails are sources.
    reduced = {p: {q for a, q in arrows if a == p} for p in cells}
    cycles = {(p, q) for p, q in arrows if p in top and (q, p) in arrows}
    facet_pairs = {(f, g) for f, q in above.items() for g, p in below.items() if p in f and q in g}
    return reduced, cycles, facet_pairs


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    # Compare the printed table as well when the paper sources are present.
    candidates = (ROOT / directory / "tables/points19.tex" for directory in ("paper", "build"))
    table19 = next((path for path in candidates if path.is_file()), None)
    parser.add_argument("--table19", type=Path, default=table19)
    parser.add_argument("--cert20", type=Path, default=ROOT / "certs/prismatoid20.txt")
    args = parser.parse_args()

    rows19 = read_certificate(ROOT / "certs/prismatoid19.txt")
    if args.table19 is not None:
        require(read_table19(args.table19) == rows19, "Table 1 differs from certs/prismatoid19.txt")
    reduced, cycles, facet_pairs = pattern(rows19, 19)
    a, b, c, d = (1, 8), (17, 19), (4, 6), (14, 15)
    expected = {p: set(target) for group, target in ((a,b), (b,c), (c,d), (d,a)) for p in group}
    require(reduced == expected, "19-row reduced pattern differs from the stated Santos pattern")
    require(not cycles and not facet_pairs, "two-cycle in the 19-row table")
    print("19 rows: 4 + 4 cells, 16 arrows, Santos pattern, no two-cycle")

    reduced, cycles, facet_pairs = pattern(read_certificate(args.cert20), 20)
    expected = {
        2: {13, 14, 18}, 3: {14, 18}, 4: {14, 17, 18}, 7: {13, 17},
        9: {13, 14, 17, 18}, 10: {13, 17}, 13: {2, 3, 4}, 14: {7, 10},
        17: {2, 3}, 18: {7, 10},
    }
    require(reduced == expected, "20-row reduced pattern differs from its expected arcs")
    require(cycles == {(2, 13)}, f"unexpected 20-row cycles: {cycles}")
    upper_witnesses = {(2, 6, 7, 8), (2, 6, 7, 9), (2, 7, 8, 9)}
    require(facet_pairs == {(f, (11, 13, 15, 17)) for f in upper_witnesses},
            "unexpected facet-pair witnesses for the 20-row cycle")
    print("20 rows: 6 + 4 cells, 25 arrows, sole two-cycle (2, 13), three facet-pair witnesses")


if __name__ == "__main__":
    main()
