#!/usr/bin/env python3
"""The graph distance between the two poles of the 13-polytope, from the output of lrs.

usage: lrs_distance.py LRS_OUTPUT.ext WEDGE.json
LRS_OUTPUT: the output of `lrs` on the 26 inequalities with the option `printcobasis 1` (for every vertex the
line "V#... facets i1 ... i13 ...": the inequalities that are tight there, numbered from 1). WEDGE.json names the
tight rows of the two poles (numbered from 0). For a simple polytope two vertices are adjacent iff they share all
but one of their tight inequalities. Prints the number of vertices and edges and the distance.
Standard library only; the vertex enumeration is lrs's (lrslib, David Avis), not ours.
"""
import json
import re
import sys
from collections import defaultdict, deque


def main():
    text = open(sys.argv[1]).read()
    w = json.load(open(sys.argv[2]))
    d = len(w['lhs'][0])
    verts = []
    for m in re.finditer(r'^V#\d+ .*?facets((?:\s+\d+)+)\s+I#', text, re.M):
        verts.append(frozenset(int(x) - 1 for x in m.group(1).split()))
    tot = re.search(r'\*Totals: vertices=(\d+) rays=(\d+) bases=(\d+)', text)
    assert tot, 'no totals line'
    nv, nr, nb = map(int, tot.groups())
    assert len(verts) == nv == nb and nr == 0, (len(verts), nv, nr, nb)
    assert all(len(v) == d for v in verts) and len(set(verts)) == len(verts), 'a vertex is not on exactly d facets'
    rid = defaultdict(list)
    for v in verts:
        for x in v:
            rid[v - {x}].append(v)
    assert all(len(g) <= 2 for g in rid.values())
    adj = defaultdict(list)
    edges = 0
    for g in rid.values():
        if len(g) == 2:
            adj[g[0]].append(g[1]); adj[g[1]].append(g[0]); edges += 1
    assert all(len(adj[v]) == d for v in verts), 'a vertex does not have d neighbours'
    a, b = frozenset(w['start_rows']), frozenset(w['target_rows'])
    assert a in adj and b in adj and not a & b, 'the poles are not vertices without a common facet'
    dist = {a: 0}; q = deque([a])
    while q:
        v = q.popleft()
        for u in adj[v]:
            if u not in dist:
                dist[u] = dist[v] + 1; q.append(u)
    assert len(dist) == len(verts), 'the graph is not connected'
    n = len(w['lhs'])
    print(f'lrs: {nv} vertices, {nr} rays, {nb} bases; every vertex on exactly {d} of the {n} inequalities; {edges} edges; '
          f'distance between the poles {dist[b]}; Hirsch bound {n - d}; eccentricity of the start pole {max(dist.values())}')
    return 0 if dist[b] > n - d else 1


if __name__ == '__main__':
    sys.exit(main())
