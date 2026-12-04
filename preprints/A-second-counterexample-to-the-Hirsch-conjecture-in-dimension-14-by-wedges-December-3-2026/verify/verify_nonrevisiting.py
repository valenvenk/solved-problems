#!/usr/bin/env python3
"""Judge of statement S1: a simplicial 5-polytope whose polar has two vertices without a non-revisiting path.

usage: verify_nonrevisiting.py CERT.json [--expect-facets N] [--expect-ridges N] [--expect-states N]

CERT.json has "points" (n rational points in dimension 5, each coordinate a string or an integer), "start" and
"target" (two lists of five labels). Exit code 0 only if all of this holds, in exact integer arithmetic:
  1. every point is a vertex of the convex hull and every facet of the hull is a simplex (each of the C(n,5)
     five-subsets is tested as a supporting plane; no supporting plane holds a sixth point);
  2. every ridge lies in exactly two facets and the dual graph is connected;
  3. "start" and "target" are facets of the hull and have no common point;
  4. no walk in the dual graph from "start" to "target" is non-revisiting: breadth-first search over the states
     (current facet, set of all labels seen so far); a step F -> G is allowed iff the one label of G outside F
     was never seen. A walk is non-revisiting iff every step passes this test, so the reachable states contain
     the end state of every non-revisiting walk;
  5. with --expect-...: the numbers of facets, ridges and reachable states are the stated ones (the judge accepts
     any certificate with properties 1 to 4; the options tie it to the numbers of the statement).
The polar of the hull is then a simple 5-polytope with n facets and two vertices that share no facet and are
joined by no non-revisiting path. Standard library only; imports rlib.py and certio.py from this directory (no
code of the search).
"""
import argparse
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import certio
import rlib


def main():
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    ap.add_argument('cert')
    ap.add_argument('--expect-facets', type=int)
    ap.add_argument('--expect-ridges', type=int)
    ap.add_argument('--expect-states', type=int)
    args = ap.parse_args()
    try:
        pts, start, target = certio.load(args.cert)
        facets, adj, ridges = certio.simplicial_hull(pts)
    except certio.CertError as e:
        print(f'REJECT: {e}')
        return 1
    n = len(pts)
    a, b = rlib.mask_of(start), rlib.mask_of(target)
    if a not in adj or b not in adj or a & b:
        print('REJECT: the marks are not two disjoint facets')
        return 1
    states = rlib.nonrevisiting_states(facets, a)
    at_target = sum(1 for (f, _) in states if f == b)
    if at_target:
        print(f'REJECT: {at_target} states of non-revisiting walks end at the target')
        return 1
    for name, want, have in (('facets', args.expect_facets, len(facets)), ('ridges', args.expect_ridges, ridges),
                             ('states', args.expect_states, len(states))):
        if want is not None and want != have:
            print(f'REJECT: {have} {name}, expected {want}')
            return 1
    print(f'ACCEPT {n} points, {len(facets)} simplex facets, {ridges} ridges; the facets {sorted(start)} and '
          f'{sorted(target)} are disjoint and no non-revisiting path joins them ({len(states)} reachable states)')
    return 0


if __name__ == '__main__':
    sys.exit(main())
