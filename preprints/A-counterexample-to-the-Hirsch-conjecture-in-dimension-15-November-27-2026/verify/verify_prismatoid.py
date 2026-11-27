#!/usr/bin/env python3
"""Verify a small 5-prismatoid by exact supporting-hyperplane enumeration."""

from collections import defaultdict, deque
from fractions import Fraction
from itertools import combinations
from math import gcd, lcm
from operator import mul
from pathlib import Path
import sys


def read_points(path):
    points = []
    for line_number, line in enumerate(Path(path).read_text().splitlines(), 1):
        line = line.strip()
        if not line or line.startswith("#"):
            continue
        fields = line.split()
        if len(fields) != 5:
            raise ValueError(f"line {line_number} must have five coordinates")
        try:
            point = tuple(map(Fraction, fields))
        except (ValueError, ZeroDivisionError) as error:
            raise ValueError(f"line {line_number} has an invalid rational") from error
        if point[-1] not in (-1, 1):
            raise ValueError(f"line {line_number} must have height 1 or -1")
        points.append(point)
    # A common scale in the four horizontal coordinates preserves the hull.
    scale = lcm(*(value.denominator for point in points for value in point[:4]))
    integral = (
        tuple(value.numerator * (scale // value.denominator) for value in point[:4])
        + (int(point[-1]),)
        for point in points
    )
    return list(dict.fromkeys(integral))


def indices(mask):
    while mask:
        bit = mask & -mask
        yield bit.bit_length() - 1
        mask ^= bit


def affine_dimension(points):
    """Rank of rows (1, x), minus one, by integer elimination."""
    basis = {}
    for point in points:
        row = [1, *point]
        for column, entry in enumerate(row):
            if not entry:
                continue
            if column not in basis:
                basis[column] = row
                break
            pivot = basis[column]
            divisor = gcd(pivot[column], entry)
            row[column:] = [
                (pivot[column] // divisor) * value - (entry // divisor) * other
                for value, other in zip(row[column:], pivot[column:])
            ]
    return len(basis) - 1


def supporting_facets(points):
    """Return each facet's point mask and one coordinate its plane solves for."""
    dimension = len(points[0])
    homogeneous = [(1, *point) for point in points]
    columns = list(range(dimension + 1))
    minors = [list(combinations(columns, size)) for size in range(dimension + 1)]
    expansions = {}
    for size in range(2, dimension + 1):
        previous = {cols: i for i, cols in enumerate(minors[size - 1])}
        expansions[size] = [
            [
                (column, previous[cols[:i] + cols[i + 1 :]], (-1) ** (size - 1 - i))
                for i, column in enumerate(cols)
            ]
            for cols in minors[size]
        ]

    bits = [1 << i for i in range(len(points))]
    facets = {}

    def extend(start, size, determinants, frame):
        # The determinants are the maximal minors of the chosen rows.
        # Each extension is a Laplace expansion along the newly appended row.
        for i in range(start, len(points) - dimension + size):
            row = homogeneous[i]
            extended = [
                sum(sign * row[col] * determinants[j] for col, j, sign in terms)
                for terms in expansions[size]
            ]
            if not any(extended):
                continue
            selected = frame | bits[i]
            if size < dimension:
                extend(i + 1, size + 1, extended, selected)
                continue
            # The size-d minors omit columns d, d-1, ..., 0 in that order.
            normal = tuple((-1) ** j * minor for j, minor in enumerate(reversed(extended)))
            on_plane = selected
            positive = negative = False
            for k, point in enumerate(homogeneous):
                if selected & bits[k]:
                    continue
                side = sum(map(mul, normal, point))
                if side > 0:
                    positive = True
                elif side < 0:
                    negative = True
                else:
                    on_plane |= bits[k]
                if positive and negative:
                    break
            else:
                # The input has full affine dimension, so at least one
                # linear coordinate has a nonzero coefficient.
                facets[on_plane] = next(j for j in range(dimension) if normal[j + 1])

    for i in range(len(points) - dimension + 1):
        extend(i + 1, 2, homogeneous[i], bits[i])
    return facets


def ridge_graph(points, facets):
    owners = defaultdict(list)
    for facet, drop in facets.items():
        members = list(indices(facet))
        if len(members) == 5:  # An affinely independent frame is a 4-simplex.
            ridges = [facet ^ (1 << i) for i in members]
        else:
            # Dropping this coordinate is injective on the facet hyperplane.
            projected = [points[i][:drop] + points[i][drop + 1 :] for i in members]
            ridges = [
                sum(1 << members[i] for i in indices(local))
                for local in supporting_facets(projected)
            ]
        for ridge in ridges:
            owners[ridge].append(facet)

    graph = {facet: [] for facet in facets}
    for ridge, pair in owners.items():
        if len(pair) != 2 or pair[0] & pair[1] != ridge:
            raise ValueError("facet list fails the ridge incidence check")
        first, second = pair
        graph[first].append(second)
        graph[second].append(first)
    return graph, len(owners)


def boundary_counts(points, facets):
    # Every proper face is an intersection of facets, including nonsimplicial
    # faces. A mask describes all input points on a face, including any extras.
    faces = set()
    for facet in facets:
        faces.update(face & facet for face in tuple(faces))
        faces.add(facet)
    faces.discard(0)
    counts = [0] * 5
    for face in faces:
        rank = affine_dimension(points[i] for i in indices(face))
        if not 0 <= rank < len(counts):
            raise ValueError("invalid face dimension")
        counts[rank] += 1
    if sum(counts[::2]) - sum(counts[1::2]) != 2:
        raise ValueError("facet list fails the Euler relation")
    return counts


def check(points, maximum):
    dimension = affine_dimension(points)
    if dimension != 5:
        raise ValueError(f"affine dimension is {dimension}, expected 5")
    bases = [
        sum(1 << i for i, point in enumerate(points) if point[-1] == height)
        for height in (1, -1)
    ]
    for height, base in zip((1, -1), bases):
        if affine_dimension(points[i] for i in indices(base)) != 4:
            raise ValueError(f"height {height} does not span a base facet")

    facets = supporting_facets(points)
    if any(base not in facets for base in bases):
        raise ValueError("facet list is missing a base")
    # A facet of a full-dimensional polytope has a d-point affine frame, so
    # exhaustive enumeration finds it. The ridge check also rules out omissions
    # independently of that argument: the full facet graph is connected, and
    # every ridge of each listed facet has its other facet in the list.
    graph, ridge_count = ridge_graph(points, facets)
    vertices, _, _, ridges, facet_count = boundary_counts(points, facets)
    if ridges != ridge_count or facet_count != len(facets):
        raise ValueError("inconsistent ridge or facet counts")

    start, end = bases
    distance = {start: 0}
    queue = deque([start])
    while queue:
        facet = queue.popleft()
        for neighbor in graph[facet]:
            if neighbor not in distance:
                distance[neighbor] = distance[facet] + 1
                queue.append(neighbor)
    if len(distance) != len(facets):
        raise ValueError("facet graph is disconnected")
    width = distance[end]
    if vertices > maximum:
        raise ValueError(f"{vertices} vertices exceed limit {maximum}")
    if width < 6:
        raise ValueError(f"width {width} is below 6")
    return vertices, facet_count, width


def main():
    try:
        if len(sys.argv) != 3:
            raise ValueError("usage: verify_prismatoid.py FILE MAX_VERTICES")
        maximum = int(sys.argv[2])
        if maximum < 1:
            raise ValueError("MAX_VERTICES must be a positive integer")
        vertices, facets, width = check(read_points(sys.argv[1]), maximum)
    except (OSError, ValueError) as error:
        print(f"REJECT {error}")
        return 1
    print(f"ACCEPT {vertices} vertices, {facets} facets, width {width}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
