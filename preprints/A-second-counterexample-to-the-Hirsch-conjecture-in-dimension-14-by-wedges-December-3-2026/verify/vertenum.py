"""Exact vertex enumeration of {y : M y <= b} by breadth-first search over the vertex-edge graph.

Generic: it uses no knowledge of how the inequalities were made. Integer (fraction-free) pivoting, so every
number is an exact integer. At a vertex with tight rows T (|T| = d, M_T invertible) the slacks s = b - M y satisfy
    D * s_R = B + G * s_T,     D = |det M_T| > 0,
for the non-tight rows R. Relaxing one tight row j moves along an edge; the ratio test over the rows with
G[i][j] < 0 gives the row that becomes tight at the other end. Ties in the ratio test (a degenerate vertex)
and columns without a negative entry (an unbounded edge) are counted, not hidden.
"""
from fractions import Fraction
from collections import deque
from rlib import det

def initial_tableau(M, b, T):
    m, d = len(M), len(M[0])
    T = list(T)
    R = [i for i in range(m) if i not in set(T)]
    MT = [[Fraction(x) for x in M[i]] for i in T]
    # invert MT by Gauss-Jordan over the rationals
    aug = [row + [Fraction(int(i == j)) for j in range(d)] for i, row in enumerate(MT)]
    for c in range(d):
        p = next((i for i in range(c, d) if aug[i][c] != 0), None)
        if p is None:
            raise ValueError("the starting rows are linearly dependent")
        aug[c], aug[p] = aug[p], aug[c]
        pv = aug[c][c]
        aug[c] = [x / pv for x in aug[c]]
        for i in range(d):
            if i != c and aug[i][c] != 0:
                f = aug[i][c]
                aug[i] = [x - f * y for x, y in zip(aug[i], aug[c])]
    inv = [row[d:] for row in aug]
    D = abs(det([list(M[i]) for i in T]))
    G = []; B = []
    for r in R:
        gam = [sum(Fraction(M[r][t]) * inv[t][k] for t in range(d)) for k in range(d)]
        beta = Fraction(b[r]) - sum(gam[k] * b[T[k]] for k in range(d))
        row = [g * D for g in gam]
        bb = beta * D
        if any(x.denominator != 1 for x in row) or bb.denominator != 1:
            raise ValueError("non-integer tableau entry")
        G.append([int(x) for x in row]); B.append(int(bb))
    return R, T, G, B, D

def pivot(rows, cols, G, B, D, ri, jc):
    """Row index ri becomes tight, column index jc stops being tight. Requires G[ri][jc] < 0."""
    piv = G[ri][jc]
    D2 = -piv
    Gr = G[ri]; Br = B[ri]
    nb = len(rows); d = len(cols)
    G2 = []; B2 = []
    for i in range(nb):
        if i == ri:
            row = list(Gr); row[jc] = -D
            G2.append(row); B2.append(Br)
            continue
        Gi = G[i]; gij = Gi[jc]
        q, rem = divmod(B[i] * D2 + gij * Br, D)
        if rem: raise ArithmeticError("inexact division in B")
        B2.append(q)
        row = [0] * d
        for k in range(d):
            if k == jc:
                row[k] = -gij
            else:
                q, rem = divmod(Gi[k] * D2 + gij * Gr[k], D)
                if rem: raise ArithmeticError("inexact division in G")
                row[k] = q
        G2.append(row)
    rows2 = list(rows); cols2 = list(cols)
    rows2[ri], cols2[jc] = cols[jc], rows[ri]
    return rows2, cols2, G2, B2, D2

def enumerate_vertices(M, b, T0, limit=None):
    m, d = len(M), len(M[0])
    rows, cols, G, B, D = initial_tableau(M, b, T0)
    if any(x < 0 for x in B):
        raise ValueError("the starting point is infeasible")
    key0 = sum(1 << j for j in cols)
    dist = {key0: 0}
    queue = deque([(rows, cols, G, B, D)])
    stats = {"degenerate_vertices": 0, "ratio_ties": 0, "unbounded_edges": 0, "max_digits": 0}
    edges = set()
    nb = m - d
    while queue:
        rows, cols, G, B, D = queue.popleft()
        key = sum(1 << j for j in cols)
        dcur = dist[key]
        if any(x <= 0 for x in B):
            stats["degenerate_vertices"] += 1
        dg = len(str(D))
        if dg > stats["max_digits"]: stats["max_digits"] = dg
        for jc in range(d):
            best = -1; tie = False
            for i in range(nb):
                g = G[i][jc]
                if g < 0:
                    if best < 0:
                        best = i
                    else:
                        lhs = B[i] * (-G[best][jc]); rhs = B[best] * (-g)
                        if lhs < rhs:
                            best = i; tie = False
                        elif lhs == rhs:
                            tie = True
            if best < 0:
                stats["unbounded_edges"] += 1
                continue
            if tie:
                stats["ratio_ties"] += 1
            nkey = (key ^ (1 << cols[jc])) | (1 << rows[best])
            edges.add((key, nkey) if key < nkey else (nkey, key))
            if nkey not in dist:
                dist[nkey] = dcur + 1
                queue.append(pivot(rows, cols, G, B, D, best, jc))
                if limit and len(dist) > limit:
                    raise RuntimeError("vertex limit exceeded")
    return dist, edges, stats

def solve_point(M, b, T):
    """Exact rational point with M_T y = b_T (Gauss-Jordan over the rationals)."""
    d = len(M[0])
    aug = [[Fraction(x) for x in M[i]] + [Fraction(b[i])] for i in T]
    for c in range(d):
        p = next((i for i in range(c, d) if aug[i][c] != 0), None)
        if p is None:
            return None
        aug[c], aug[p] = aug[p], aug[c]
        pv = aug[c][c]
        aug[c] = [x / pv for x in aug[c]]
        for i in range(d):
            if i != c and aug[i][c] != 0:
                f = aug[i][c]
                aug[i] = [x - f * y for x, y in zip(aug[i], aug[c])]
    return [aug[i][d] for i in range(d)]

def tight_set_of_point(M, b, y):
    """Returns (bitmask of tight rows, feasible?) for an exact rational point."""
    key = 0; ok = True
    for i, row in enumerate(M):
        v = sum(Fraction(a) * x for a, x in zip(row, y))
        if v == b[i]: key |= 1 << i
        elif v > b[i]: ok = False
    return key, ok
