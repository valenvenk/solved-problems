#!/usr/bin/env python3
"""Judge of an explicit inequality description of the 13-polytope (exit code 0 only on ACCEPT).

usage: verify_inequalities.py WEDGE.json [--same-as CERT.json --wedge 10,11,...] [--expect-vertices N] [--expect-distance N]

WEDGE.json: "lhs" (m rows of d integers), "rhs" (m integers), meaning lhs . z <= rhs, and "start_rows",
"target_rows" (d row numbers each, from 0): the rows that are tight at the two poles.

Checked in exact integer arithmetic, from the inequalities alone (the enumerator vertenum.py,
breadth-first search by exact pivots from the start pole):
  - the start pole is a feasible point, the polytope is bounded (no pivot is unbounded),
  - it is simple (no degenerate vertex, no tie in a ratio test, every vertex on exactly d rows),
  - every row is tight at some vertex (at a simple vertex each tight row is a facet), edges = d V / 2,
  - the two poles are vertices without a common row, and their distance in the graph exceeds m - d.

With --same-as: the program also builds the wedge inequalities from the 18 points of CERT.json exactly as
verify_wedges.py does (rows 0..n-1 the labels, then one row -t <= 0 for each wedge label) and checks that the two
systems have the same vertices as sets of tight rows. Then WEDGE.json is, with its row numbering, the eight-fold
wedge of the polar of the 18 points, up to an affine change of coordinates.

Standard library only; no code of the search.
"""
import argparse
import json
import sys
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
    return ok, facts, V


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
    ap.add_argument('--expect-vertices', type=int)
    ap.add_argument('--expect-distance', type=int)
    args = ap.parse_args()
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
    try:
        ok, f, V = check(M, b, sorted(S), target)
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
            ok2, f2, V2 = check(M2, b2, [i for i in range(len(M2)) if (start2 >> i) & 1], target2)
        except (ValueError, ArithmeticError, certio.CertError) as e:
            print(f'REJECT: {e}')
            return 1
        same = ok2 and V2 == V and start2 == start and target2 == target and len(M2) == m and len(M2[0]) == d
        print(f'the wedge of {args.same_as.name} over {W} built here: vertices {f2["vertices"]}, edges {f2["edges"]}, distance '
              f'{f2["distance"]}; the same vertices as sets of tight rows and the same poles: {same}')
        if not same:
            print('REJECT: the inequality file is not the wedge of the certificate with this row numbering')
            return 1
    if f['distance'] > f['bound']:
        print(f'ACCEPT dimension {d}, {m} facets, two vertices at distance {f["distance"]} > {f["bound"]}')
        return 0
    print(f'REJECT: distance {f["distance"]}, bound {f["bound"]}')
    return 1


if __name__ == '__main__':
    sys.exit(main())
