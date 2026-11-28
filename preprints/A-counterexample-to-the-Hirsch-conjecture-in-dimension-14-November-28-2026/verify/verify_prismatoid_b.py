#!/usr/bin/env python3
"""Exact incremental hull check. Facets use one-based coordinate row numbers."""

import argparse
import json
from collections import Counter, deque
from fractions import Fraction
from functools import cache
from itertools import combinations
from math import gcd, lcm
from pathlib import Path


def primitive(row):
    divisor = gcd(*row) or 1
    return tuple(value // divisor for value in row)


def echelon(rows):
    """Integer row elimination, preserving the rational row space."""
    pivots = {}
    for row in rows:
        for col, pivot in sorted(pivots.items()):
            if row[col]:
                row = primitive(tuple(
                    pivot[col] * value - row[col] * entry
                    for value, entry in zip(row, pivot)
                ))
        for col, value in enumerate(row):
            if value:
                pivots[col] = row
                break
    return pivots


def affine_rank(points):
    # The rows are homogeneous with strictly positive last coordinates.
    return len(echelon(points)) - 1


def integer_row(row):
    scale = lcm(*(value.denominator for value in row))
    return tuple(int(value * scale) for value in row)


def dot(left, right):
    return sum(a * b for a, b in zip(left, right))


def simplex_support(points, opposite):
    """Solve a codimension-one nullspace and orient it toward <= 0."""
    pivots = echelon(points)
    column_count = len(opposite)
    free, = set(range(column_count)) - pivots.keys()
    normal = [Fraction(0)] * column_count
    normal[free] = Fraction(1)
    for col in sorted(pivots, reverse=True):
        row = pivots[col]
        normal[col] = -Fraction(dot(row[col + 1:], normal[col + 1:])) / row[col]
    normal = integer_row(normal)
    return normal if dot(normal, opposite) < 0 else tuple(-x for x in normal)


def describe_hull(points):
    dimension = len(points[0]) - 1

    @cache
    def face_rank(indices):
        return affine_rank(points[index] for index in indices)

    simplex = frozenset()
    for index in range(len(points)):
        candidate = simplex | {index}
        if face_rank(candidate) == len(simplex):
            simplex = candidate
            if len(simplex) == dimension + 1:
                break
    if len(simplex) != dimension + 1:
        raise ValueError("hull is not full dimensional")

    facets = {
        simplex_support((points[i] for i in simplex - {j}), points[j]): simplex - {j}
        for j in simplex
    }
    processed = set(simplex)
    for index, point in enumerate(points):
        if index in simplex:
            continue
        processed.add(index)
        sides = {normal: dot(normal, point) for normal in facets}
        visible = [normal for normal in facets if sides[normal] > 0]
        behind = [normal for normal in facets if sides[normal] < 0]
        updated = {
            normal: face | {index} if sides[normal] == 0 else face
            for normal, face in facets.items() if sides[normal] <= 0
        }
        # A new facet extends an old ridge. The two old facet inequalities
        # spanning its normal cone must have strictly opposite signs at p.
        # If one sign is zero, that old facet already survives and grows.
        for outer in visible:
            for inner in behind:
                ridge = facets[outer] & facets[inner]
                if len(ridge) < dimension - 1 or face_rank(ridge) != dimension - 2:
                    continue
                normal = primitive(tuple(
                    sides[outer] * b - sides[inner] * a
                    for a, b in zip(outer, inner)
                ))
                if normal not in updated:
                    updated[normal] = frozenset(
                        i for i in processed if dot(normal, points[i]) == 0
                    )
        facets = updated

    # The smallest face containing a point is the common active face.
    # It is zero dimensional exactly when the active linear normals span R^d.
    vertices = frozenset(i for i in range(len(points)) if len(echelon(
        normal[:-1] for normal, face in facets.items() if i in face
    )) == dimension)
    faces = sorted(tuple(sorted(face & vertices)) for face in facets.values())
    return vertices, faces


def ridge_graph(points, facets):
    dimension = len(points[0]) - 1
    incidence = [frozenset(face) for face in facets]
    neighbors = [[] for _ in facets]
    for left, right in combinations(range(len(facets)), 2):
        common = incidence[left] & incidence[right]
        if len(common) >= dimension - 1 and affine_rank(
            points[index] for index in common
        ) == dimension - 2:
            neighbors[left].append(right)
            neighbors[right].append(left)
    return neighbors


def distances(neighbors, start):
    distance = {start: 0}
    predecessor = {}
    queue = deque([start])
    while queue:
        node = queue.popleft()
        for neighbor in neighbors[node]:
            if neighbor not in distance:
                distance[neighbor] = distance[node] + 1
                predecessor[neighbor] = node
                queue.append(neighbor)
    return distance, predecessor


def read_points(path):
    points = []
    for line in path.read_text().splitlines():
        fields = line.split("#", 1)[0].split()
        if fields:
            if len(fields) != 5:
                raise ValueError("expected five coordinates per point")
            points.append(integer_row([Fraction(field) for field in fields] + [Fraction(1)]))
    if not points or len(set(map(primitive, points))) != len(points):
        raise ValueError("expected distinct points")
    return points


def analyze(points):
    if any(abs(p[4]) != p[5] for p in points):
        raise ValueError("expected every point on a base")
    vertices, facets = describe_hull(points)
    bases = []
    for sign in (1, -1):
        base = tuple(sorted(i for i in vertices if points[i][4] == sign * points[i][5]))
        if base not in facets:
            raise ValueError("expected a facet at each of heights +1 and -1")
        bases.append(facets.index(base))
    neighbors = ridge_graph(points, facets)
    distance, predecessor = distances(neighbors, bases[0])
    if len(distance) != len(facets):
        raise ValueError("disconnected facet graph")

    path = [bases[1]]
    while path[-1] != bases[0]:
        path.append(predecessor[path[-1]])
    one_based = [tuple(i + 1 for i in face) for face in facets]
    layers = Counter(distance.values())
    return {
        "vertices": len(vertices),
        "vertex_rows": sorted(i + 1 for i in vertices),
        "facets": one_based,
        "bases": [one_based[i] for i in bases],
        "ridge_count": sum(map(len, neighbors)) // 2,
        "width": distance[bases[1]],
        "path": [one_based[i] for i in reversed(path)],
        "distance_layers": [layers[i] for i in range(max(layers) + 1)],
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("file", type=Path)
    parser.add_argument("max_vertices", type=int)
    parser.add_argument("--summary", action="store_true", help="print one line in place of the JSON record")
    args = parser.parse_args()
    if args.max_vertices < 1:
        parser.error("max_vertices must be a positive integer")
    try:
        result = analyze(read_points(args.file))
    except (OSError, ValueError, ZeroDivisionError) as error:
        parser.exit(1, f"REJECT {error}\n")
    accept = result["vertices"] <= args.max_vertices and result["width"] >= 6
    if args.summary:
        print("%s %d vertices, %d facets, %d ridges, width %d; facets at distance 0, 1, 2, ... from the upper base: %s"
              % ("ACCEPT" if accept else "REJECT", result["vertices"], len(result["facets"]), result["ridge_count"],
                 result["width"], " ".join(map(str, result["distance_layers"]))))
    else:
        print(json.dumps(result))
    return 0 if accept else 1


if __name__ == "__main__":
    raise SystemExit(main())
