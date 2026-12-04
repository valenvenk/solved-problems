#!/usr/bin/env python3
"""Judge of statement S2: the wedge polytope. Exit code 0 only if it is a counterexample to the Hirsch conjecture.

usage: verify_wedges.py CERT.json --wedge 1,2,4,8,9,10,11,12,15 [--expect-vertices N] [--expect-distance N]
       (the list: all free labels of certs/zero19.json)

Input: a JSON file with "points" (n rational points in dimension 5, each coordinate a string or an integer),
"start" and "target", and the labels to wedge over (--wedge 1,2,4,... ; they must be free: in neither mark).
The program first checks, exactly, that the points are in convex position, that every facet of the hull is a
simplex and that the two marks are disjoint facets (certio.py).

The program builds the polar {x : H_i . x <= 1} of the centred points, adds for every label f of the list one
variable t_f with 0 <= t_f <= 1 - H_f . x (the wedge over the facet of f), enumerates the vertices of the resulting
polytope from the inequalities alone in exact arithmetic (vertenum.py in this directory, a generic enumeration
by exact pivots), and checks: bounded, simple, every row a facet, both poles are vertices, and

    distance(start pole, target pole) > (number of inequalities) - (dimension).

The start pole lies on the facets of "start" and on the bottom t_f = 0 of every wedge; the target pole on the
facets of "target" and on the top of every wedge. Standard library only.
"""
import argparse
import json
import sys
import time
from math import lcm
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import certio
import rlib
import vertenum as ve


def main():
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    ap.add_argument('cert', type=Path)
    ap.add_argument('--wedge', type=str, required=True, help='labels to wedge over, comma separated')
    ap.add_argument('--expect-vertices', type=int)
    ap.add_argument('--expect-distance', type=int)
    args = ap.parse_args()
    # The certificate is read strictly, and the hull is checked first (without
    # this the program accepted rows of different lengths and a wedge over a point that is no vertex of the hull).
    try:
        pts, start_labels, target_labels = certio.load(args.cert)
        facets, adj, ridges = certio.simplicial_hull(pts)
    except certio.CertError as e:
        print(f'REJECT: {e}')
        return 1
    n, d0 = len(pts), certio.DIM
    A = rlib.mask_of(start_labels)
    B = rlib.mask_of(target_labels)
    if A not in adj or B not in adj or A & B:
        print('REJECT: the marks are not two disjoint facets of the hull')
        return 1
    try:
        W = [int(x) for x in args.wedge.split(',')]          # an empty field is an error
    except ValueError:
        print('REJECT: the wedge list is not a list of labels')
        return 2
    if len(set(W)) != len(W) or any(not 0 <= f < n or ((A | B) >> f) & 1 for f in W):
        print('a wedge label is repeated, out of range or in a mark')
        return 2
    cen = [sum(p[k] for p in pts) / n for k in range(d0)]
    h = [[p[k] - cen[k] for k in range(d0)] for p in pts]
    D = 1
    for row in h:
        for x in row:
            D = lcm(D, x.denominator)
    H = [[int(x * D) for x in row] for row in h]
    k = len(W)
    d = d0 + k
    M, b = [], []
    for i in range(n):
        row = list(H[i]) + [0] * k
        if i in W:
            row[d0 + W.index(i)] = 1
        M.append(row); b.append(1)
    for j in range(k):
        row = [0] * d
        row[d0 + j] = -1
        M.append(row); b.append(0)
    m = len(M)
    start = A | sum(1 << (n + j) for j in range(k))
    target = B | sum(1 << f for f in W)
    t0 = time.time()
    T0 = [i for i in range(m) if (start >> i) & 1]
    dist, edges, st = ve.enumerate_vertices(M, b, T0)
    V = set(dist)
    used = 0
    for key in V:
        used |= key
    simple = st['degenerate_vertices'] == 0 and st['ratio_ties'] == 0 and all(bin(x).count('1') == d for x in V)
    bounded = st['unbounded_edges'] == 0
    allrows = used == (1 << m) - 1
    pole = dist.get(target)
    bound = m - d
    print(f'points {n}, wedge labels {W}: dimension {d}, inequalities {m}, vertices {len(V)}, edges {len(edges)} '
          f'[{time.time() - t0:.1f} s]')
    print(f'bounded {bounded}, simple {simple}, every row a facet {allrows}, edges = d V / 2: {2 * len(edges) == d * len(V)}')
    print(f'start pole on rows {T0}; target pole is a vertex: {target in V}; common rows: {bin(start & target).count("1")}')
    print(f'distance between the poles: {pole}; Hirsch bound (inequalities - dimension): {bound}; '
          f'eccentricity of the start pole: {max(dist.values())}')
    good = bounded and simple and allrows and pole is not None and 2 * len(edges) == d * len(V)
    for name, want, have in (('vertices', args.expect_vertices, len(V)), ('distance', args.expect_distance, pole)):
        if want is not None and want != have:
            print(f'REJECT: {name} {have}, expected {want}')
            return 1
    if good and pole > bound:
        print(f'ACCEPT dimension {d}, {m} facets, two vertices at distance {pole} > {bound}')
        return 0
    print('REJECT' + ('' if good else ' (a structural check failed)') + f': distance {pole}, bound {bound}')
    return 1


if __name__ == '__main__':
    sys.exit(main())
