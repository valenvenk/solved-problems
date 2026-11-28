#!/usr/bin/env python3
"""Exact check of Proposition "links" of the paper on a 5-prismatoid (Claude, 2026-11-27).

usage: links_exact.py POINTS_FILE [POINTS_FILE ...]

POINTS_FILE: 20 points, four coordinates and the height (+1 or -1), as in
certs/prismatoid20.txt. For the file itself and for each deletion of one
point the script computes, in exact rational arithmetic:

- the facets of the convex hull (with the hull routine of the exact judge
  verify/verify_polytope15.py);
- the number of dual paths of length 5 between the two bases, by counting
  in the facet graph (two facets are adjacent if they share a ridge; here
  every lateral facet must be a simplex, and the script stops if not);
- the same number as the proposition gives it: the sum, over the edges pq
  with p in the + base and q in the - base, of the adjacent pairs of mixed
  triangles in the link of pq that touch pure triangles of both signs;
- the number of type changes of every link.

It stops with an error if the two numbers differ or if a link has exactly
two type changes. Standard library only.
"""
import itertools
import sys
from collections import defaultdict
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent / "verify"))
import verify_polytope15 as judge  # noqa: E402


def facets_of(lines):
    """Exact facets (sets of point numbers) of the hull of the points given as text lines."""
    points, labels = [], []
    for line in lines:
        fields = line.split()
        points.append(tuple(map(judge.Fraction, fields)))
        labels.append(int(fields[-1]))
    scales = [judge.lcm(*(x.denominator for x in col)) for col in zip(*points)]
    rows = [tuple(x.numerator * (s // x.denominator) for x, s in zip(p, scales)) + (1,) for p in points]
    hull = judge.boundary(rows)
    facets = set()
    for simplex, values in hull.items():
        assert min(values) == 0 and max(values) > 0
        facets.add(frozenset(i for i, x in enumerate(values) if x == 0))
    return facets, labels


def analyse(lines):
    facets, labels = facets_of(lines)
    plus = frozenset(i for i, s in enumerate(labels) if s == 1)
    minus = frozenset(i for i, s in enumerate(labels) if s == -1)
    assert plus in facets and minus in facets, "a base is not a facet"
    lateral = [f for f in facets if f != plus and f != minus]
    assert all(len(f) == 5 for f in lateral), "a lateral facet is not a simplex"
    kind = {f: len(f & plus) for f in lateral}                   # number of + vertices: 4, 3, 2, 1
    by_ridge = defaultdict(list)
    for f in lateral:
        for v in f:
            by_ridge[f - {v}].append(f)
    assert all(len(v) <= 2 for v in by_ridge.values())
    neighbours = defaultdict(list)
    for pair in by_ridge.values():
        if len(pair) == 2:
            neighbours[pair[0]].append(pair[1])
            neighbours[pair[1]].append(pair[0])
    # paths (4,1) - (3,2) - (2,3) - (1,4), counted directly in the facet graph
    count = {f: 1 for f in lateral if kind[f] == 4}
    for k in (3, 2, 1):
        for f in lateral:
            if kind[f] == k:
                count[f] = sum(count[g] for g in neighbours[f] if kind[g] == k + 1)
    direct = sum(count[f] for f in lateral if kind[f] == 1)
    # the same number link by link
    by_links, changes_seen, per_link = 0, [], []
    for p in plus:
        for q in minus:
            triangles = [f - {p, q} for f in lateral if p in f and q in f]
            if not triangles:
                continue
            sign = {t: len(t & plus) for t in triangles}             # 3: pure +, 2, 1: mixed, 0: pure -
            by_edge = defaultdict(list)
            for t in triangles:
                for e in itertools.combinations(sorted(t), 2):
                    by_edge[frozenset(e)].append(t)
            assert all(len(v) == 2 for v in by_edge.values()), "the link is not a closed surface"

            def touches_pure(t):
                same = frozenset(v for v in t if (v in plus) == (sign[t] == 2))
                return any(sign[u] in (0, 3) for u in by_edge[same] if u != t)

            changes = here = 0
            for a, b in by_edge.values():
                if {sign[a], sign[b]} == {1, 2}:
                    changes += 1
                    if touches_pure(a) and touches_pure(b):
                        here += 1
            assert changes != 2, "a link with exactly two type changes"
            by_links += here
            if changes:
                changes_seen.append(changes)
            if here:
                per_link.append((here, changes))
    assert direct == by_links, (direct, by_links)
    return direct, sorted(set(changes_seen)), per_link


def main():
    for name in sys.argv[1:]:
        lines = [line for line in Path(name).read_text().splitlines() if line.strip() and not line.startswith("#")]
        energy, changes, _ = analyse(lines)
        print(f"{name}: {len(lines)} points, {energy} paths of length 5; type changes per link: {changes}")
        results, single = [], []
        for skip in range(len(lines)):
            energy, changes, per_link = analyse(lines[:skip] + lines[skip + 1:])
            results.append(energy)
            if energy == 4:
                # how the four paths are spread over the links: (paths in the link, its type changes)
                single.append(f"row {skip + 1}: {per_link}")
        print("  after the deletion of row 1, 2, ...:", " ".join(map(str, results)))
        print("  deletions that leave 4 paths, as (paths in a link, type changes of that link):", "; ".join(single))
        print("  both counts agree in all", len(lines) + 1, "configurations; no link has exactly two type changes")


if __name__ == "__main__":
    main()
