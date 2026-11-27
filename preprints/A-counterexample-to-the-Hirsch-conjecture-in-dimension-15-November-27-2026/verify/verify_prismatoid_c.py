#!/usr/bin/env python3
"""Verify a width-six-or-greater 5-prismatoid via the normal maps of its bases."""

import argparse
from collections import defaultdict, deque
from fractions import Fraction
from itertools import combinations
from math import gcd, lcm
from operator import mul
from pathlib import Path


def dot(a, b):
    return sum(map(mul, a, b))


def difference(a, b):
    return tuple(x - y for x, y in zip(a, b))


def primitive(ray):
    # Keep the sign: antipodal spherical vertices are different.
    scale = gcd(*ray)
    return tuple(x // scale for x in ray)


def read_bases(path):
    layers = {1: set(), -1: set()}
    for number, line in enumerate(path.read_text().splitlines(), 1):
        fields = line.partition("#")[0].split()
        if not fields:
            continue
        if len(fields) != 5:
            raise ValueError(f"expected five coordinates on line {number}")
        *point, height = map(Fraction, fields)
        if height not in layers:
            raise ValueError(f"expected height +1 or -1 on line {number}")
        layers[height].add(tuple(point))
    # A positive uniform dilation of each base preserves its normal fan.
    bases = []
    for layer in layers.values():
        scale = lcm(*(x.denominator for p in layer for x in p))
        bases.append([tuple(int(x * scale) for x in p) for p in sorted(layer)])
    return bases


def perpendicular(a, b, c):
    # Signed 3-by-3 minors of three rows in R^4.
    def minor(i, j, k):
        return (a[i] * (b[j] * c[k] - b[k] * c[j])
                + a[j] * (b[k] * c[i] - b[i] * c[k])
                + a[k] * (b[i] * c[j] - b[j] * c[i]))
    return (minor(1, 2, 3), -minor(0, 2, 3), minor(0, 1, 3), -minor(0, 1, 2))


def base_fan(points):
    """Return outward facet rays (with incidence masks) and the true vertices."""
    facets = {}
    for p, q, r, s in combinations(points, 4):
        normal = perpendicular(difference(q, p), difference(r, p), difference(s, p))
        if not any(normal):
            continue
        values = [dot(normal, v) for v in points]
        level = dot(normal, p)
        low, high = min(values), max(values)
        if low == high or level not in (low, high):
            continue
        if level == low:
            normal = tuple(-x for x in normal)
        facets[primitive(normal)] = sum(1 << i for i, x in enumerate(values) if x == level)
    if not facets:
        # An independent facet frame and a point strictly off it witness rank 4.
        raise ValueError("each base must have affine dimension four")
    vertices = []
    for i in range(len(points)):
        bit = 1 << i
        face = (1 << len(points)) - 1
        for mask in facets.values():
            if mask & bit:
                face &= mask
        if face == bit:
            vertices.append(i)
    return facets, vertices


def is_edge(cone, a, b):
    # A pointed 2-face has exactly two rays. The common active inequalities
    # cut out the smallest face containing a and b, even in a lower-rank cone.
    common = cone[a] & cone[b]
    return sum((mask & common) == common for mask in cone.values()) == 2


def clip(cone, wall, bit):
    """Intersect a pointed cone with wall.u >= 0; masks index tight inequalities."""
    values = {ray: dot(wall, ray) for ray in cone}
    kept = {ray: mask | bit if values[ray] == 0 else mask
            for ray, mask in cone.items() if values[ray] >= 0}
    # Each new extreme ray cuts the relative interior of an old 2-face.
    positive = [ray for ray in cone if values[ray] > 0]
    negative = [ray for ray in cone if values[ray] < 0]
    for a in positive:
        for b in negative:
            if is_edge(cone, a, b):
                ray = primitive(tuple(values[a] * y - values[b] * x for x, y in zip(a, b)))
                kept[ray] = (cone[a] & cone[b]) | bit
    return kept


def overlay(top, bottom, top_facets, top_vertices, bottom_vertices):
    """Union of the 1- and 2-faces of all pairs of intersected vertex cones."""
    graph = defaultdict(set)
    for i in top_vertices:
        # In N(top[i]), bit k means u.(top[i]-top[k]) = 0.
        start = {ray: mask for ray, mask in top_facets.items() if mask & (1 << i)}
        for j in bottom_vertices:
            cone = start
            for k in bottom_vertices:
                if k != j:
                    wall = difference(bottom[j], bottom[k])
                    cone = clip(cone, wall, 1 << (len(top) + k))
                    if not cone:
                        break
            for ray in cone:
                graph[ray]  # Include even an intersection consisting of one ray.
            for a, b in combinations(cone, 2):
                if is_edge(cone, a, b):
                    graph[a].add(b)
                    graph[b].add(a)
    return graph


def analyze(top, bottom):
    plus, p = base_fan(top)
    minus, m = base_fan(bottom)
    graph = overlay(top, bottom, plus, p, m)
    if not (plus.keys() | minus.keys()) <= graph.keys():
        raise ValueError("missing a base facet normal in the common refinement")
    distance = dict.fromkeys(plus, 0)
    queue = deque(plus)
    while queue:
        ray = queue.popleft()
        for other in graph[ray]:
            if other not in distance:
                distance[other] = distance[ray] + 1
                queue.append(other)
    if len(distance) != len(graph):
        raise ValueError("disconnected common refinement")
    fan_distance = min(distance[ray] for ray in minus)
    return (len(p), len(m), len(plus), len(minus), len(graph),
            sum(map(len, graph.values())) // 2, fan_distance)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("file", type=Path)
    parser.add_argument("max_vertices", type=int)
    args = parser.parse_args()
    if args.max_vertices < 1:
        parser.error("max_vertices must be positive")
    try:
        p, m, plus, minus, rays, edges, distance = analyze(*read_bases(args.file))
    except (OSError, ValueError, ZeroDivisionError) as error:
        parser.exit(1, f"REJECT {error}\n")
    width = distance + 2  # Matschke, Santos and Weibel, Lemma 1.2.
    ok = p + m <= args.max_vertices and width >= 6
    print("ACCEPT" if ok else "REJECT", f"{p + m} vertices ({p}+{m}),",
          f"base facets {plus}+{minus}, overlay {rays} rays and {edges} edges,",
          f"fan distance {distance}, width {width}")
    return 0 if ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
