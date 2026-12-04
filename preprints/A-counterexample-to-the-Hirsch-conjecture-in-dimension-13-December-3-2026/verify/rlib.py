"""Exact routines for the two judges of this directory.
Nothing here imports code of the search or another checker. Only the Python standard library.

hull:      every 5-subset of the points is tested as a supporting simplex with exact integer arithmetic.
nonrevisiting search: breadth-first search over states (current facet, set of all labels seen so far).
"""
from fractions import Fraction
from itertools import combinations
from math import lcm, gcd
from collections import deque

def to_fractions(points):
    return [[Fraction(x) for x in row] for row in points]

def int_rows(points):
    rows = []
    for p in points:
        den = 1
        for x in p:
            den = lcm(den, x.denominator)
        rows.append(tuple(int(x * den) for x in p) + (den,))
    return rows

def mask_of(ids):
    m = 0
    for i in ids:
        m |= 1 << i
    return m

def labels_of(m):
    return [i for i in range(m.bit_length()) if (m >> i) & 1]

def det(m):
    """Exact integer determinant by Bareiss fraction-free elimination."""
    m = [list(r) for r in m]
    n = len(m)
    sign = 1
    prev = 1
    for k in range(n - 1):
        if m[k][k] == 0:
            swap = next((i for i in range(k + 1, n) if m[i][k] != 0), None)
            if swap is None:
                return 0
            m[k], m[swap] = m[swap], m[k]
            sign = -sign
        for i in range(k + 1, n):
            for j in range(k + 1, n):
                m[i][j] = (m[i][j] * m[k][k] - m[i][k] * m[k][j]) // prev
        prev = m[k][k]
    return sign * m[n - 1][n - 1]

def rank(rows):
    """Rank of a rational matrix (list of lists of Fractions)."""
    m = [list(r) for r in rows]
    r = 0
    cols = len(m[0]) if m else 0
    for c in range(cols):
        piv = next((i for i in range(r, len(m)) if m[i][c] != 0), None)
        if piv is None:
            continue
        m[r], m[piv] = m[piv], m[r]
        for i in range(len(m)):
            if i != r and m[i][c] != 0:
                f = m[i][c] / m[r][c]
                m[i] = [a - f * b for a, b in zip(m[i], m[r])]
        r += 1
    return r

def plane_through(rows, ids):
    """Integer hyperplane (normal of length d, offset) through the d points rows[i], i in ids (homogeneous rows).
    Value at homogeneous point q is sum(normal[t]*q[t]) + offset*q[d]. Uses (d+1)x(d+1) cofactors."""
    d = len(rows[0]) - 1
    M = [rows[i] for i in ids]
    coef = []
    for k in range(d + 1):
        minor = [r[:k] + r[k + 1:] for r in M]
        coef.append((-1) ** k * det(minor))
    return coef  # value(q) = sum(coef[t] * q[t] for t in range(d+1))

def brute_hull(points):
    """All supporting planes spanned by d points. Returns (simplex facets as masks, list of nonsimplicial supports)."""
    rows = int_rows(points)
    n = len(rows)
    d = len(rows[0]) - 1
    facets = []
    nons = []
    for ids in combinations(range(n), d):
        coef = plane_through(rows, ids)
        if not any(coef):
            continue  # the d points are affinely dependent: they span no hyperplane
        pos = neg = zero = False
        inside = set(ids)
        for i in range(n):
            if i in inside:
                continue
            v = sum(c * x for c, x in zip(coef, rows[i]))
            if v > 0:
                pos = True
            elif v < 0:
                neg = True
            else:
                zero = True
            if pos and neg:
                break
        if pos and neg:
            continue
        if zero:
            nons.append(mask_of(ids))
        else:
            facets.append(mask_of(ids))
    return sorted(facets), nons

def adjacency(facets):
    owners = {}
    for f in facets:
        for i in labels_of(f):
            owners.setdefault(f ^ (1 << i), []).append(f)
    adj = {f: [] for f in facets}
    bad = 0
    for pair in owners.values():
        if len(pair) == 2:
            f, g = pair
            adj[f].append(g)
            adj[g].append(f)
        else:
            bad += 1
    return adj, len(owners), bad

def nonrevisiting_states(facets, a):
    """Breadth-first search over (facet, labels seen so far) from (a, a). A step F -> G (G adjacent to F) is
    allowed iff the one label of G that is not in F has never been seen. Returns dict state -> distance."""
    adj, _, _ = adjacency(facets)
    start = (a, a)
    dist = {start: 0}
    queue = deque([start])
    while queue:
        st = queue.popleft()
        f, seen = st
        for g in adj[f]:
            if (g & ~f) & seen:
                continue
            child = (g, seen | g)
            if child not in dist:
                dist[child] = dist[st] + 1
                queue.append(child)
    return dist

def ordinary_walk_levels(facets, a, b, free):
    """Second method. Breadth-first search over (facet, set of free labels touched) for ordinary walks from a.
    Returns {S: shortest length of a walk from a to b that touches exactly the free set S}."""
    adj, _, _ = adjacency(facets)
    bit = {j: 1 << k for k, j in enumerate(free)}
    def touched(f):
        s = 0
        for j in labels_of(f):
            if j in bit:
                s |= bit[j]
        return s
    at = {f: touched(f) for f in facets}
    start = (a, at[a])
    dist = {start: 0}
    queue = deque([start])
    while queue:
        st = queue.popleft()
        f, s = st
        for g in adj[f]:
            child = (g, s | at[g])
            if child not in dist:
                dist[child] = dist[st] + 1
                queue.append(child)
    return {s: L for (f, s), L in dist.items() if f == b}
