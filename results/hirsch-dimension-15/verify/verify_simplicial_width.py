#!/usr/bin/env python3
"""Exact judge for a simplicial prismatoid whose two bases are simplices (Claude).

usage: verify_simplicial_width.py FILE MIN_WIDTH

FILE: one point per line, d integer coordinates and then the base label (+1
or -1). Lines that start with '#' are comments. The number of points must be
2d: d with each label. (This is the last step of Santos's lifting: a
d-prismatoid with 2d vertices.)

The judge prints ACCEPT and exits 0 only if all of this holds, in exact
integer arithmetic:

1. Every facet in its list is checked from scratch: its d points, with one
   more point r, are affinely independent, and every point outside the facet
   is strictly on the same side of its hyperplane as r. So each listed set
   is a facet of the convex hull, it is a simplex, and it contains no other
   input point.
2. The list is complete: every (d-1)-subset ("ridge") of every listed facet
   lies in exactly two listed facets. Why this is enough: in a polytope each
   ridge lies in exactly two facets, so the list is closed under "go to the
   facet on the other side of a ridge"; the dual graph of a polytope is
   connected; so a nonempty closed list is the list of all facets.
3. Both label classes are facets in the list, the two are parallel, and every
   point is in a facet. (By 1, a point in a facet is a vertex: the facet is a
   simplex on its d points. Parallel: the affine function that is 0 on the +
   base has one value on all - points.)
4. The distance between the two bases, in the graph "two facets are adjacent
   if they share a ridge", is at least MIN_WIDTH (breadth-first search).

How the facets are found does not matter for soundness: a wrong candidate
fails check 1, a missing facet fails check 2. Candidates come from a ratio
test on the same exact table.

The table for a facet F and a point r outside F: integers T[j][k] and D > 0
with  D * H(j) = sum over k in F + [r] of T[j][k] * H(k),  where H(p) is the
point p with a 1 appended. The judge checks this identity by multiplication
for every facet, so the elimination that produces T is not trusted either.
T[j][r] / D is then the value at j of the affine function that is 0 on F and
1 at r.

Codex's review of 2026-11-26 found two defects of the first version: it did
not check that the bases are parallel, and it read rows of unequal length.
Both are corrected; its two inputs are in the test file.

Standard library only. It does not import any search or construction code.
"""
import sys
from collections import deque


def fail(message):
    print("REJECT " + message)
    sys.exit(1)


def read(path):
    points, labels = [], []
    for line in open(path):
        fields = line.split("#")[0].split()
        if not fields:
            continue
        try:
            row = [int(x) for x in fields]
        except ValueError:
            fail("a field is not an integer: " + line.strip()[:60])
        if row[-1] not in (1, -1):
            fail("the last field must be the label +1 or -1")
        if points and len(row) != len(points[0]):
            fail("the rows do not all have the same number of fields")
        if len(row) < 3:
            fail("a row needs at least two coordinates and a label")
        points.append(row[:-1] + [1])           # homogeneous coordinates
        labels.append(row[-1])
    if not points:
        fail("the file has no points")
    return points, labels


def table(H, basis):
    """Integers T, D with D * H[j] = sum_k T[j][k] * H[basis[k]], D > 0; None if the basis is dependent."""
    m, n = len(basis), len(H)
    # Row c of the system: sum_k x_k * H[basis[k]][c] = H[j][c], for every right-hand side j.
    A = [[H[b][c] for b in basis] + [H[j][c] for j in range(n)] for c in range(m)]
    prev = 1
    for col in range(m):
        pivot_row = next((i for i in range(col, m) if A[i][col] != 0), None)
        if pivot_row is None:
            return None, 0
        if pivot_row != col:
            A[col], A[pivot_row] = A[pivot_row], A[col]
        pivot_line, pivot = A[col], A[col][col]
        for i in range(m):
            if i == col:
                continue
            factor, line = A[i][col], A[i]
            new = []
            for x, y in zip(line, pivot_line):
                q, rem = divmod(pivot * x - factor * y, prev)
                if rem:
                    fail("internal: inexact division in the elimination")
                new.append(q)
            A[i] = new
        prev = pivot
    D = prev
    sign = 1 if D > 0 else -1
    T = [[sign * A[k][m + j] for k in range(m)] for j in range(n)]
    D *= sign
    # Do not trust the elimination: check the identity by multiplication.
    for j in range(n):
        Tj, Hj = T[j], H[j]
        for c in range(m):
            if sum(Tj[k] * H[basis[k]][c] for k in range(m)) != D * Hj[c]:
                fail("internal: the table does not satisfy its identity")
    return T, D


def main():
    if len(sys.argv) != 3:
        print(__doc__)
        sys.exit(2)
    H, labels = read(sys.argv[1])
    min_width = int(sys.argv[2])
    n = len(H)
    d = len(H[0]) - 1
    plus = frozenset(i for i in range(n) if labels[i] == 1)
    minus = frozenset(i for i in range(n) if labels[i] == -1)
    if n != 2 * d or len(plus) != d or len(minus) != d:
        fail("need 2d points, d with each label (d = %d, points %d)" % (d, n))
    if len(set(map(tuple, H))) != n:
        fail("a point occurs twice")

    facets = {}                     # facet (frozenset of d points) -> index
    order = []                      # facets in the order of discovery
    reference = {}                  # facet -> a point outside it, on the inner side
    ridge_count = {}                # ridge (frozenset of d-1 points) -> facets that contain it
    queue = deque()

    def add(facet, r):
        if facet not in facets:
            facets[facet] = len(order)
            order.append(facet)
            reference[facet] = r
            queue.append(facet)

    add(plus, min(minus))
    while queue:
        F = queue.popleft()
        r = reference[F]
        members = sorted(F)
        T, D = table(H, members + [r])
        if T is None:
            fail("a candidate facet with its reference point is affinely dependent")
        rcol = len(members)
        outside = [j for j in range(n) if j not in F]
        # Check 1: every point outside F is strictly on the side of r.
        for j in outside:
            if T[j][rcol] <= 0:
                fail("a candidate is not a facet, or it is not a simplex: point %d" % j)
        # Check 3b (only for the + base): the - points all have the same value of the
        # affine function that is 0 on the + base. Then the two bases are parallel.
        if F == plus and len({T[j][rcol] for j in minus}) != 1:
            fail("the two bases are not parallel")
        for k, x in enumerate(members):
            ridge = F - {x}
            ridge_count.setdefault(ridge, []).append(F)
            # Candidate for the facet on the other side of this ridge: the function
            # c_x + t * c_r (0 on the ridge, positive at x) with the smallest t that
            # keeps it >= 0 on all points: t = max over j of -T[j][k] / T[j][rcol].
            best = None
            tie = False
            for j in outside:
                a, b = -T[j][k], T[j][rcol]            # the ratio a / b, with b > 0
                if best is None:
                    best, ba, bb = j, a, b
                    continue
                diff = a * bb - ba * b
                if diff > 0:
                    best, ba, bb, tie = j, a, b, False
                elif diff == 0:
                    tie = True
            if tie:
                fail("a tie in the ratio test: the polytope is not simplicial")
            add(ridge | {best}, x)

    # Check 2: every ridge of every listed facet lies in exactly two listed facets.
    for ridge, owners in ridge_count.items():
        if len(owners) != 2:
            fail("a ridge lies in %d listed facets" % len(owners))
    # Check 3.
    if minus not in facets:
        fail("the - base is not a facet")
    covered = set()
    for F in order:
        covered |= F
    if len(covered) != n:
        fail("a point is in no facet")
    # Check 4: breadth-first search from the + base.
    neighbours = {F: [] for F in order}
    for ridge, (F, G) in ridge_count.items():
        neighbours[F].append(G)
        neighbours[G].append(F)
    distance = {plus: 0}
    queue = deque([plus])
    while queue:
        F = queue.popleft()
        for G in neighbours[F]:
            if G not in distance:
                distance[G] = distance[F] + 1
                queue.append(G)
    if len(distance) != len(order):
        fail("the dual graph is not connected")
    width = distance[minus]
    summary = "dimension %d, %d vertices, %d facets (all simplices), %d ridges, width %d" % (
        d, n, len(order), len(ridge_count), width)
    if width < min_width:
        fail(summary + " is below the required %d" % min_width)
    print("ACCEPT " + summary)


if __name__ == "__main__":
    main()
