#!/usr/bin/env python3
"""Judge of an explicit inequality description of a simple polytope with two marked vertices (exit code 0 only on
ACCEPT). It is general: it accepts any system with the properties below, in any dimension; the options --expect-...
tie a run to stated numbers.

usage: verify_inequalities.py WEDGE.json [--same-as CERT.json --wedge 10,11,... [--affine]]
           [--expect-dimension D] [--expect-rows M] [--expect-vertices N] [--expect-distance N]
           [--expect-diameter N] [--expect-farthest-pairs N]

WEDGE.json: "lhs" (m rows of d integers), "rhs" (m integers), meaning lhs . z <= rhs, and "start_rows",
"target_rows" (d row numbers each, from 0): the rows that are tight at the two poles.

Checked in exact integer arithmetic, from the inequalities alone (the enumerator vertenum.py,
breadth-first search by exact pivots from the start pole):
  - the start pole is a feasible point, the polytope is bounded (no pivot is unbounded),
  - it is simple (no degenerate vertex, no tie in a ratio test, every vertex on exactly d rows),
  - every row is tight at some vertex (at a simple vertex each tight row is a facet), edges = d V / 2,
  - the two poles are vertices without a common row, and their distance in the graph exceeds m - d.

With --expect-diameter or --expect-farthest-pairs: the distances between all pairs of vertices, by a search
from every vertex at once with bit sets (standard library; 20 seconds for 11,968 vertices); the diameter and
the number of unordered pairs at that distance must be the expected ones, and the program prints whether the
two poles are such a pair.

With --same-as: the program also builds the wedge inequalities from the points of CERT.json exactly as
verify_wedges.py does (rows 0..n-1 the labels, then one row -t <= 0 for each wedge label) and checks that the two
systems have the same vertices as sets of tight rows and the same poles. This is equality of the labelled
combinatorial type (the face lattice with its facet labels), which is what the graph statements need. It is NOT
affine equivalence: a projective image of the wedge passes this comparison.

With --affine (needs --same-as): the two systems must also be affinely equivalent with matching rows. Test: at
the start pole write every other slack as an affine function of the d tight slacks, s_r = beta_r + sum_k
gamma_rk s_k. The systems are related by an invertible affine map that matches the rows if and only if there
are positive numbers lambda_r, mu_k with beta'_r = lambda_r beta_r and gamma'_rk = lambda_r gamma_rk / mu_k
(each row may be scaled by a positive number). Then WEDGE.json is the wedge of the certificate in other affine
coordinates.

Standard library only; the program imports nothing of the search.
"""
import argparse
import json
import sys
from fractions import Fraction
from math import lcm
from pathlib import Path

JUDGES = Path(__file__).resolve().parent
sys.path.insert(0, str(JUDGES))
import certio            # noqa: E402
import rlib              # noqa: E402
import vertenum as ve    # noqa: E402


def no_duplicate_keys(pairs):
    seen = {}
    for k, v in pairs:
        if k in seen:
            raise ValueError(f'duplicate key {k}')
        seen[k] = v
    return seen


def check(M, b, T0, target):
    """Returns (ok, facts, vertex set as masks of tight rows)."""
    m, d = len(M), len(M[0])
    dist, edges, st = ve.enumerate_vertices(M, b, T0)
    V = set(dist)
    used = 0
    for key in V:
        used |= key
    facts = dict(
        vertices=len(V), edges=len(edges), bounded=st['unbounded_edges'] == 0,
        simple=st['degenerate_vertices'] == 0 and st['ratio_ties'] == 0 and all(bin(x).count('1') == d for x in V),
        every_row_a_facet=used == (1 << m) - 1, handshake=2 * len(edges) == d * len(V),
        distance=dist.get(target), bound=m - d, eccentricity=max(dist.values()))
    ok = facts['bounded'] and facts['simple'] and facts['every_row_a_facet'] and facts['handshake'] \
        and facts['distance'] is not None
    return ok, facts, V, edges


def all_pairs(V, edges):
    """Diameter of the graph and the unordered pairs at that distance. reach[v] is the set of vertices within
    k steps of v as the bits of one integer; one round replaces it by the union over v and its neighbours."""
    order = sorted(V)
    index = {v: i for i, v in enumerate(order)}
    nb = [[] for _ in order]
    for a, b in edges:
        nb[index[a]].append(index[b]); nb[index[b]].append(index[a])
    n = len(order)
    full = (1 << n) - 1
    reach = [1 << i for i in range(n)]
    k = 0
    while True:
        if all(r == full for r in reach):
            break
        new = []
        for i in range(n):
            r = reach[i]
            for j in nb[i]:
                r |= reach[j]
            new.append(r)
        if new == reach:
            return None, []                      # not connected
        before, reach, k = reach, new, k + 1
    if k == 0:
        return 0, []
    pairs = []
    for i in range(n):
        miss = full & ~before[i]                 # the vertices at distance exactly k from i
        while miss:
            low = miss & -miss
            j = low.bit_length() - 1
            if i < j:
                pairs.append((order[i], order[j]))
            miss ^= low
    return k, pairs


def affinely_equal(M1, b1, M2, b2, T):
    """True iff {M1 y <= b1} and {M2 y <= b2} are related by an invertible affine map that sends row i to a
    positive multiple of row i. T: d independent rows; in each system they are tight at a vertex (the start
    pole) at which every other row of that system has a positive slack. The caller has checked this (both
    systems are simple at that vertex). Without that hypothesis the answer False can be wrong."""
    R1, T1, G1, B1, D1 = ve.initial_tableau(M1, b1, T)
    R2, T2, G2, B2, D2 = ve.initial_tableau(M2, b2, T)
    if R1 != R2 or list(T1) != list(T2):
        return False
    d = len(T1)
    mu = [None] * d
    for r in range(len(R1)):
        if B1[r] <= 0 or B2[r] <= 0:
            return False
        lam = Fraction(B2[r] * D1, B1[r] * D2)                      # beta'_r / beta_r
        for k in range(d):
            g1, g2 = Fraction(G1[r][k], D1), Fraction(G2[r][k], D2)
            if (g1 == 0) != (g2 == 0):
                return False
            if g1 == 0:
                continue
            m = lam * g1 / g2                                        # mu_k
            if m <= 0 or (mu[k] is not None and mu[k] != m):
                return False
            mu[k] = m
    return True


def wedge_system(cert, W):
    """The inequalities of verify_wedges.py (same construction, same row order)."""
    pts, start_labels, target_labels = certio.load(cert)
    facets, adj, ridges = certio.simplicial_hull(pts)
    n, d0 = len(pts), certio.DIM
    A, B = rlib.mask_of(start_labels), rlib.mask_of(target_labels)
    if A not in adj or B not in adj or A & B:
        raise certio.CertError('the marks are not two disjoint facets of the hull')
    if len(set(W)) != len(W) or any(not 0 <= f < n or ((A | B) >> f) & 1 for f in W):
        raise certio.CertError('a wedge label is repeated, out of range or in a mark')
    cen = [sum(p[k] for p in pts) / n for k in range(d0)]
    h = [[p[k] - cen[k] for k in range(d0)] for p in pts]
    den = 1
    for row in h:
        for x in row:
            den = lcm(den, x.denominator)
    H = [[int(x * den) for x in row] for row in h]
    k = len(W)
    M, b = [], []
    for i in range(n):
        row = list(H[i]) + [0] * k
        if i in W:
            row[d0 + W.index(i)] = 1
        M.append(row); b.append(1)
    for j in range(k):
        row = [0] * (d0 + k)
        row[d0 + j] = -1
        M.append(row); b.append(0)
    start = A | sum(1 << (n + j) for j in range(k))
    target = B | sum(1 << f for f in W)
    return M, b, start, target


def main():
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    ap.add_argument('wedge_file', type=Path)
    ap.add_argument('--same-as', type=Path)
    ap.add_argument('--wedge', type=str)
    ap.add_argument('--affine', action='store_true')
    ap.add_argument('--expect-dimension', type=int)
    ap.add_argument('--expect-rows', type=int)
    ap.add_argument('--expect-vertices', type=int)
    ap.add_argument('--expect-distance', type=int)
    ap.add_argument('--expect-diameter', type=int)
    ap.add_argument('--expect-farthest-pairs', type=int)
    args = ap.parse_args()
    if args.affine and args.same_as is None:
        print('REJECT: --affine needs --same-as')
        return 2
    if args.wedge is not None and args.same_as is None:
        print('REJECT: --wedge needs --same-as')
        return 2
    try:
        w = json.loads(args.wedge_file.read_text(), object_pairs_hook=no_duplicate_keys, parse_float=lambda s: (_ for _ in ()).throw(ValueError('a decimal number')))
        M, b = w['lhs'], w['rhs']
        m = len(M)
        d = len(M[0])
        if not (m == len(b) and m > d > 0 and all(type(r) is list and len(r) == d and all(type(x) is int for x in r) for r in M)
                and all(type(x) is int for x in b)):
            raise ValueError('lhs and rhs are not an integer system of m rows and d columns')
        S, T = w['start_rows'], w['target_rows']
        for rows in (S, T):
            if not (type(rows) is list and len(rows) == d and len(set(rows)) == d and all(type(i) is int and 0 <= i < m for i in rows)):
                raise ValueError('a pole is not a list of d different row numbers')
    except (ValueError, KeyError, TypeError, IndexError) as e:
        print(f'REJECT: cannot read the inequality file: {e}')
        return 1
    start, target = rlib.mask_of(S), rlib.mask_of(T)
    if start & target:
        print('REJECT: the poles have a common row')
        return 1
    for name, want, have in (('dimension', args.expect_dimension, d), ('rows', args.expect_rows, m)):
        if want is not None and want != have:
            print(f'REJECT: {name} {have}, expected {want}')
            return 1
    try:
        ok, f, V, edges = check(M, b, sorted(S), target)
    except (ValueError, ArithmeticError) as e:
        print(f'REJECT: {e}')
        return 1
    print(f'{m} inequalities in dimension {d}: vertices {f["vertices"]}, edges {f["edges"]}; bounded {f["bounded"]}, simple '
          f'{f["simple"]}, every row a facet {f["every_row_a_facet"]}, edges = d V / 2: {f["handshake"]}')
    print(f'distance between the poles: {f["distance"]}; Hirsch bound (inequalities - dimension): {f["bound"]}; '
          f'eccentricity of the start pole: {f["eccentricity"]}')
    if not ok:
        print('REJECT (a structural check failed)')
        return 1
    for name, want, have in (('vertices', args.expect_vertices, f['vertices']), ('distance', args.expect_distance, f['distance'])):
        if want is not None and want != have:
            print(f'REJECT: {name} {have}, expected {want}')
            return 1
    if args.same_as is not None:
        if not args.wedge:
            print('REJECT: --same-as needs --wedge')
            return 2
        try:
            W = [int(x) for x in args.wedge.split(',')]
            M2, b2, start2, target2 = wedge_system(args.same_as, W)
            ok2, f2, V2, edges2 = check(M2, b2, [i for i in range(len(M2)) if (start2 >> i) & 1], target2)
        except (ValueError, ArithmeticError, certio.CertError) as e:
            print(f'REJECT: {e}')
            return 1
        same = ok2 and V2 == V and start2 == start and target2 == target and len(M2) == m and len(M2[0]) == d
        print(f'the wedge of {args.same_as.name} over {W} built here: vertices {f2["vertices"]}, edges {f2["edges"]}, distance '
              f'{f2["distance"]}; the same vertices as sets of tight rows and the same poles: {same}')
        if not same:
            print('REJECT: the inequality file does not have the labelled combinatorial type of the wedge of the certificate')
            return 1
        if args.affine:
            try:
                aff = affinely_equal(M, b, M2, b2, sorted(S))
            except (ValueError, ArithmeticError) as e:
                print(f'REJECT: {e}')
                return 1
            print(f'affinely equivalent to that wedge with matching rows: {aff}')
            if not aff:
                print('REJECT: the inequality file is not an affine image of the wedge of the certificate with matching rows')
                return 1
    if args.expect_diameter is not None or args.expect_farthest_pairs is not None:
        diam, pairs = all_pairs(V, edges)
        poles = (min(start, target), max(start, target))
        print(f'all pairs: diameter {diam}, attained by {len(pairs)} unordered pair(s); the two poles are such a pair: '
              f'{poles in set(pairs)}')
        for name, want, have in (('diameter', args.expect_diameter, diam), ('farthest pairs', args.expect_farthest_pairs, len(pairs))):
            if want is not None and want != have:
                print(f'REJECT: {name} {have}, expected {want}')
                return 1
    if f['distance'] > f['bound']:
        print(f'ACCEPT dimension {d}, {m} facets, two vertices at distance {f["distance"]} > {f["bound"]}')
        return 0
    print(f'REJECT: distance {f["distance"]}, bound {f["bound"]}')
    return 1


if __name__ == '__main__':
    sys.exit(main())
