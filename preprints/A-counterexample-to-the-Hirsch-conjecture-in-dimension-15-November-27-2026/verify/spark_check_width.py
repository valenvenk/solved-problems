#!/usr/bin/env python3
"""Independent exact check of a d-prismatoid and of its width.

Written by Claude in the Spark session on 2026-11-26 WITHOUT reading
verify_prismatoid.py, verify_prismatoid_b.py, verify_polytope15.py or anything
in search/, so that a bug in one checker is unlikely to repeat in the other
(AGENTS.md rule 3). Standard library only. The same day it was extended from
dimension 5 to any dimension d; the output for d = 5 is unchanged.

Usage:  python3 spark_check_width.py FILE [MAXV]

FILE has one point per line: x1 ... x(d-1) h, with h = 1 or h = -1, so the
dimension d is the number of numbers per line. '#' starts a comment. Every
number is read as an exact rational (Fraction of the decimal string); then the
whole configuration is scaled by the common denominator to integers (a
dilation does not change faces).

Checks, all exact:
  1. d numbers per point (d >= 3), h in {1, -1}, both values occur, no
     repeated point.
  2. The points span R^d.
  3. Facets: for every d-subset, the cofactor vector c in Z^(d+1) is orthogonal
     to the d points (x, 1); c = 0 means affinely dependent. If all points lie
     on one side of c, the points on c form a facet. Facets are deduplicated by
     their point sets. (Self-check: c . (x, 1) = 0 on the subset.)
  4. Every point is a vertex: the facets through it meet in it alone.
  5. The bases {h = 1} and {h = -1} are facets.
  6. Face lattice = all intersections of facets. Dimension of a face = affine
     rank of its points - 1. Requires f0 = n, every (d-2)-face in exactly two
     facets, and Euler's relation f0 - f1 + ... +- f(d-1) = 1 - (-1)^d.
  7. Dual graph: two facets are adjacent if they meet in a (d-2)-face.
     Width = number of edges of a shortest path from one base to the other.

Exit 0 and print PASS only if all checks hold, the width is at least d + 1
(more than d: the case of Santos's theorem) and, if MAXV is given, the number
of vertices is at most MAXV.
"""
import sys
from fractions import Fraction
from itertools import combinations
from math import gcd
from collections import deque


def fail(msg):
    print("FAIL:", msg)
    sys.exit(1)


def read_points(path):
    rows = []
    with open(path) as fh:
        for line in fh:
            line = line.split("#", 1)[0].strip()
            if not line:
                continue
            rows.append([Fraction(t) for t in line.split()])
    if not rows:
        fail("no points")
    d = len(rows[0])
    if d < 3:
        fail("%d numbers per line; need at least 3" % d)
    for r in rows:
        if len(r) != d:
            fail("lines with %d and %d numbers" % (d, len(r)))
    return rows, d


def lcm(a, b):
    return a // gcd(a, b) * b


def det(M):
    """Exact determinant of a square integer matrix (Bareiss elimination)."""
    n = len(M)
    A = [r[:] for r in M]
    sign, prev = 1, 1
    for k in range(n - 1):
        if A[k][k] == 0:
            sw = next((i for i in range(k + 1, n) if A[i][k] != 0), None)
            if sw is None:
                return 0
            A[k], A[sw] = A[sw], A[k]
            sign = -sign
        for i in range(k + 1, n):
            for j in range(k + 1, n):
                A[i][j] = (A[i][j] * A[k][k] - A[i][k] * A[k][j]) // prev
        prev = A[k][k]
    return sign * A[n - 1][n - 1]


def rank(rows):
    """Exact rank of an integer matrix (fraction-free elimination)."""
    m = [r[:] for r in rows]
    if not m:
        return 0
    r = 0
    for c in range(len(m[0])):
        piv = next((i for i in range(r, len(m)) if m[i][c] != 0), None)
        if piv is None:
            continue
        m[r], m[piv] = m[piv], m[r]
        for i in range(len(m)):
            if i != r and m[i][c] != 0:
                a, b = m[r][c], m[i][c]
                row = [a * y - b * x for x, y in zip(m[r], m[i])]
                g = 0
                for v in row:
                    g = gcd(g, v)
                m[i] = [v // g for v in row] if g > 1 else row
        r += 1
        if r == len(m):
            break
    return r


def main():
    if len(sys.argv) not in (2, 3):
        print(__doc__)
        sys.exit(2)
    pts, d = read_points(sys.argv[1])
    maxv = int(sys.argv[2]) if len(sys.argv) == 3 else None
    n = len(pts)
    if n < d + 2:
        fail("only %d points" % n)

    # 1. heights and repeats
    for p in pts:
        if p[d - 1] not in (1, -1):
            fail("height %s is not 1 or -1" % p[d - 1])
    if len({tuple(p) for p in pts}) != n:
        fail("a point is repeated")
    top = frozenset(i for i in range(n) if pts[i][d - 1] == 1)
    bot = frozenset(i for i in range(n) if pts[i][d - 1] == -1)
    if not top or not bot:
        fail("one of the two heights does not occur")

    # integer homogeneous coordinates (x1..x(d-1), h, 1), scaled
    D = 1
    for p in pts:
        for x in p:
            D = lcm(D, x.denominator)
    Q = [[int(x * D) for x in p] + [1] for p in pts]

    # 2. full dimension
    if rank(Q) != d + 1:
        fail("the points do not span R^%d" % d)

    # 3. facets
    facets = set()
    for S in combinations(range(n), d):
        M = [Q[i] for i in S]
        c = []
        for j in range(d + 1):
            minor = [row[:j] + row[j + 1:] for row in M]
            c.append((-1) ** j * det(minor))
        if not any(c):
            continue
        for i in S:
            if sum(a * b for a, b in zip(c, Q[i])) != 0:
                fail("internal error: cofactor vector not orthogonal")
        vals = [sum(a * b for a, b in zip(c, q)) for q in Q]
        if all(v >= 0 for v in vals) or all(v <= 0 for v in vals):
            facets.add(frozenset(i for i in range(n) if vals[i] == 0))
    facets = sorted(facets, key=sorted)

    # 4. every point is a vertex
    for i in range(n):
        through = [F for F in facets if i in F]
        if not through:
            fail("point %d lies on no facet" % i)
        common = frozenset.intersection(*through)
        if common != {i}:
            fail("point %d is not a vertex (facets through it share %s)" % (i, sorted(common)))

    # 5. bases are facets
    fset = set(facets)
    if top not in fset or bot not in fset:
        fail("a base is not a facet")

    # 6. face lattice and Euler
    faces = set(facets)
    frontier = set(facets)
    while frontier:
        new = set()
        for A in frontier:
            for F in facets:
                B = A & F
                if B and B not in faces:
                    new.add(B)
        faces |= new
        frontier = new
    dim = {}
    for G in faces:
        dim[G] = rank([Q[i] for i in G]) - 1
    f = [0] * d
    for G, k in dim.items():
        if not 0 <= k <= d - 1:
            fail("face of dimension %d" % k)
        f[k] += 1
    if any(dim[F] != d - 1 for F in facets):
        fail("a facet does not have dimension %d" % (d - 1))
    if f[0] != n or any(dim.get(frozenset([i])) != 0 for i in range(n)):
        fail("f0 = %d, expected %d" % (f[0], n))
    for G, k in dim.items():
        if k == d - 2:
            m = sum(1 for F in facets if G <= F)
            if m != 2:
                fail("a ridge lies in %d facets" % m)
    euler = sum((-1) ** k * f[k] for k in range(d))
    if euler != 1 - (-1) ** d:
        fail("Euler relation gives %d, f-vector %s" % (euler, f))

    # 7. dual graph and width
    idx = {F: k for k, F in enumerate(facets)}
    adj = [[] for _ in facets]
    for a, b in combinations(range(len(facets)), 2):
        if dim.get(facets[a] & facets[b]) == d - 2:
            adj[a].append(b)
            adj[b].append(a)
    dist = [-1] * len(facets)
    s, t = idx[top], idx[bot]
    dist[s] = 0
    dq = deque([s])
    while dq:
        u = dq.popleft()
        for v in adj[u]:
            if dist[v] < 0:
                dist[v] = dist[u] + 1
                dq.append(v)
    width = dist[t]
    prefix = "" if d == 5 else "dimension %d, " % d
    info = prefix + "%d vertices (%d+%d), f-vector %s, width %d" % (n, len(top), len(bot), f, width)
    if width < d + 1:
        fail(info)
    if maxv is not None and n > maxv:
        fail(info + ", more than %d vertices" % maxv)
    print("PASS", info)
    sys.exit(0)


if __name__ == "__main__":
    main()
