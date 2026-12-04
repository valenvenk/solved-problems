#!/usr/bin/env python3
"""Exact facet enumeration and base distance for a rational prismatoid.

Rows contain coordinates followed by a base label (+1 or -1). With --legacy
the final coordinate is also the label. The target requires 2d vertices in
dimension d and width at least d+1 (d = 15 by default, or --dimension 14).
--control-width W checks an exact distance in any dimension and prints CONTROL.
"""
import argparse
from collections import deque
from fractions import Fraction
from math import gcd, lcm
from pathlib import Path
import sys


def require(condition, message):
    if not condition:
        raise ValueError(message)


def bits(mask):
    while mask:
        bit = mask & -mask
        yield bit
        mask ^= bit


def read_points(path, legacy):
    points, labels = [], []
    for line in Path(path).read_text().splitlines():
        fields = line.partition('#')[0].split()
        if not fields:
            continue
        label = int(fields[-1])
        require(label in (-1, 1), "invalid base label")
        row = tuple(map(Fraction, fields if legacy else fields[:-1]))
        require(len(row) >= 2 and (not points or len(row) == len(points[0])),
                "bad coordinate count")
        points.append(row)
        labels.append(label)
    require(set(labels) == {-1, 1}, "need two nonempty bases")
    require(len(set(points)) == len(points), "duplicate points")
    # One positive scale per coordinate is an invertible linear map. The
    # trailing 1 turns affine functionals into ordinary dot products.
    scales = [lcm(*(x.denominator for x in col)) for col in zip(*points)]
    rows = [tuple(x.numerator * (s // x.denominator) for x, s in zip(p, scales))
            + (1,) for p in points]
    plus = sum(1 << i for i, label in enumerate(labels) if label == 1)
    return rows, plus, ((1 << len(rows)) - 1) ^ plus


def basis(rows):
    """Indices of independent rows, using integer elimination."""
    pivots, indices = {}, []
    for i, row in enumerate(rows):
        a = list(row)
        for j in sorted(pivots):
            if a[j]:
                b = pivots[j]
                a = [b[j]*x - a[j]*y for x, y in zip(a, b)]
                g = gcd(*a)
                if g:
                    a = [x // g for x in a]
        if any(a):
            j = next(j for j, x in enumerate(a) if x)
            pivots[j] = a
            indices.append(i)
            if len(indices) == len(row):
                break
    return indices


def determinant(rows):
    """Bareiss determinant with row pivoting."""
    a = [list(row) for row in rows]
    last = sign = 1
    for j in range(len(a) - 1):
        k = next((k for k in range(j, len(a)) if a[k][j]), None)
        if k is None:
            return 0
        if k != j:
            a[j], a[k] = a[k], a[j]
            sign = -sign
        pivot = a[j][j]
        for i in range(j + 1, len(a)):
            for k in range(j + 1, len(a)):
                a[i][k] = (a[i][k]*pivot - a[i][j]*a[j][k]) // last
        last = pivot
    return sign * a[-1][-1]


def primitive(values):
    g = gcd(*values)
    require(g > 0, "zero hyperplane")
    return tuple(x // g for x in values)


def boundary(rows):
    """Build a triangulation of the entire boundary by successive insertion.

    Each d-point simplex carries the evaluations of one supporting affine
    functional on *all* input points. The current hull is on its >= 0 side.
    """
    frame = basis(rows)
    require(len(frame) == len(rows[0]), "input does not span its dimension")
    matrix = [rows[i] for i in frame]
    sign = 1 if determinant(matrix) > 0 else -1
    processed = sum(1 << i for i in frame)
    hull = {}
    for j, i in enumerate(frame):
        # Signed barycentric coordinate, with a positive common factor.
        values = [sign * determinant(matrix[:j] + [p] + matrix[j+1:]) for p in rows]
        hull[processed ^ (1 << i)] = primitive(values)

    for i in range(len(rows)):
        bit = 1 << i
        if processed & bit:
            continue
        # Remove the strictly visible open patch. The horizon consists of
        # its simplex ridges occurring once; the other ridges occur twice.
        visible = [s for s, a in hull.items() if a[i] < 0]
        horizon = {}
        for s in visible:
            a = hull.pop(s)
            for b in bits(s):
                r = s ^ b
                if r in horizon:
                    del horizon[r]
                else:
                    horizon[r] = a
        for r, a in horizon.items():
            adjacent = [hull[r | b] for b in bits(processed & ~r) if r | b in hull]
            require(len(adjacent) == 1, "inconsistent horizon")
            t = adjacent[0]
            require(t[i] >= 0, "visible horizon neighbor")
            # Cone from i to this horizon ridge. Since a[i]<0, i lies
            # outside the old simplex plane, so the d new points again
            # span a hyperplane. Both coefficients below are nonnegative.
            # This affine functional vanishes at i and on r.
            if t[i]:
                values = [t[i]*x - a[i]*y for x, y in zip(a, t)]
                hull[r | bit] = primitive(values)
            else:
                hull[r | bit] = t
        # Coning the horizon and keeping the nonvisible simplices gives
        # the entire new boundary, including extensions of coplanar facets.
        processed |= bit
    return hull


def verify(rows, plus, minus):
    hull = boundary(rows)
    all_rows = plus | minus
    minimal_face = [all_rows] * len(rows)
    facets = {}
    pieces = {}
    for simplex, a in hull.items():
        require(min(a) == 0 and max(a) > 0, "hyperplane does not support")
        f = sum(1 << i for i, x in enumerate(a) if x == 0)
        # Every point outside f has strictly positive value. The d points
        # of simplex are affinely independent by the induction in boundary.
        require(simplex & f == simplex, "simplex outside supporting plane")
        pieces[simplex] = f
        if f not in facets:
            spanning = [rows[b.bit_length() - 1] for b in bits(simplex)]
            require(len(basis(spanning)) == len(rows[0]) - 1, "facet rank")
            facets[f] = a
            for b in bits(f):
                minimal_face[b.bit_length() - 1] &= f
    require(plus in facets and minus in facets, "a claimed base is not a facet")
    # The plus functional is constant on all rows of each spanning base.
    require(len(set(facets[plus])) == 2, "base hyperplanes are not parallel")
    require(all(mask == 1 << i for i, mask in enumerate(minimal_face)),
            "an input point is not a vertex")
    # Intersecting all facets through p gives its minimal face, whose
    # vertices are input points. A singleton intersection thus certifies p.

    # Each true ridge is covered by simplex ridges of the triangulation.
    # An interface of two different support planes contains d-1 independent
    # points and hence spans a true ridge. Record its full zero-set intersection.
    # Count the incident facets of EVERY ridge. Closure under ridge neighbors
    # is sufficient for completeness because the dual graph of a polytope is
    # connected. Interfaces inside one plane are triangulation cuts only.
    owner, ridges = {}, {}
    graph = {f: [] for f in facets}
    for s, f in pieces.items():
        for b in bits(s):
            r = s ^ b
            if r not in owner:
                owner[r] = f
                continue
            h = owner[r]
            require(h is not None, "third simplex on a triangulation ridge")
            owner[r] = None
            if h != f:
                ridge = h & f
                pair = (min(h, f), max(h, f))
                if ridge in ridges:
                    require(ridges[ridge] == pair, "third facet on a ridge")
                else:
                    ridges[ridge] = pair
                    graph[f].append(h)
                    graph[h].append(f)
    require(all(f is None for f in owner.values()), "unpaired triangulation ridge")

    # Direct incidence count against the full facet list for each true ridge.
    containing = [0] * len(rows)
    for j, f in enumerate(facets):
        for b in bits(f):
            containing[b.bit_length() - 1] |= 1 << j
    for ridge in ridges:
        points = iter(bits(ridge))
        candidates = containing[next(points).bit_length() - 1]
        for b in points:
            candidates &= containing[b.bit_length() - 1]
        require(candidates.bit_count() == 2, "ridge incidence count")

    distances = {plus: 0}
    queue = deque([plus])
    while queue:
        f = queue.popleft()
        for h in graph[f]:
            if h not in distances:
                distances[h] = distances[f] + 1
                queue.append(h)
    require(len(distances) == len(facets), "dual graph is disconnected")
    return len(facets), distances[minus]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('points')
    parser.add_argument('--legacy', action='store_true')
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument('--dimension', type=int, choices=(14, 15), default=15)
    mode.add_argument('--control-width', type=int, metavar='W')
    args = parser.parse_args()
    rows, plus, minus = read_points(args.points, args.legacy)
    d, n = len(rows[0]) - 1, len(rows)
    target = args.control_width is None
    if target:
        require((d, n) == (args.dimension, 2 * args.dimension),
                f"target requires dimension {args.dimension} and {2 * args.dimension} vertices")
    facets, width = verify(rows, plus, minus)
    summary = f"dimension {d}, {n} vertices, {facets} facets, width {width}"
    require(width >= d + 1 if target else width == args.control_width, summary)
    print("ACCEPT" if target else "CONTROL", summary)


if __name__ == '__main__':
    try:
        main()
    except (ValueError, ZeroDivisionError, OSError) as error:
        sys.exit(f"REJECT {error}")
