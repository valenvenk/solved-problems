#!/usr/bin/env python3
"""The distance between the two poles of the polytope of an inequality file, from the output of lrs.

usage: lrs_distance.py LRS_OUTPUT.ext[.gz] WEDGE.json [--expect-vertices N] [--expect-distance N]

LRS_OUTPUT: the output of `lrs` on the inequalities of WEDGE.json (the .ine file next to the inequality file
has them). Only the list of points between "begin" and "end" is read; the rest of the transcript (name,
comments, records, totals) is ignored and not validated. The list is not trusted: lrs_read.py checks in exact
arithmetic that every point satisfies the inequalities of WEDGE.json and lies on exactly d of them, that no two
points have the same tight rows, and that every point has d neighbours in the list. For each tight row, exactly
one neighbour releases that row while keeping the others tight. Then the list is the whole vertex set of a
bounded simple polytope (lrs_read.py has the argument). Exit code 0 only if all of that holds, the expected numbers
(if given) are the computed ones, and the distance between the poles exceeds the Hirsch bound m - d. Standard
library only; the vertex enumeration is lrs's (lrslib, David Avis).
"""
import argparse
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import lrs_read   # noqa: E402


def main():
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    ap.add_argument('ext'); ap.add_argument('system')
    ap.add_argument('--expect-vertices', type=int); ap.add_argument('--expect-distance', type=int)
    args = ap.parse_args()
    try:
        M, b, verts, adj, start, target = lrs_read.load(args.ext, args.system)
    except lrs_read.LrsError as e:
        print(f'REJECT: {e}')
        return 1
    m, d = len(M), len(M[0])
    dist = lrs_read.bfs(adj, start)
    edges = sum(len(a) for a in adj.values()) // 2
    used = set().union(*verts)
    if len(used) != m:
        print('REJECT: a row is tight at no vertex')
        return 1
    print(f'the list of lrs: {len(verts)} points; every point satisfies the {m} inequalities and lies on exactly {d} of them; '
          f'for each tight row, exactly one neighbour releases that row while keeping the others tight; so the list is the '
          f'whole vertex set of a bounded simple polytope; all {m} rows are tight somewhere; {edges} edges; distance between '
          f'the poles {dist[target]}; Hirsch bound {m - d}; eccentricity of the start pole {max(dist.values())}')
    for name, want, have in (('vertices', args.expect_vertices, len(verts)), ('distance', args.expect_distance, dist[target])):
        if want is not None and want != have:
            print(f'REJECT: {name} {have}, expected {want}')
            return 1
    if dist[target] > m - d:
        print(f'ACCEPT dimension {d}, {m} facets, two vertices at distance {dist[target]} > {m - d}')
        return 0
    print(f'REJECT: distance {dist[target]}, bound {m - d}')
    return 1


if __name__ == '__main__':
    sys.exit(main())
