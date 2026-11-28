#!/usr/bin/env python3
"""Reproduce the rational lifts of the two 20-point starts or the 19-point start."""

import argparse
from fractions import Fraction
from math import lcm
from pathlib import Path

# (row to suspend, opposite row to perturb, suspension half-height).
# One-based row numbers in the original certificate.
RECIPES = {
    'primary': [
        (16, 9, 4096), (4, 18, 4096), (20, 6, 256), (2, 19, 4096),
        (13, 8, 256), (7, 17, 256), (11, 10, 256), (3, 12, 4096),
        (15, 1, 256), (5, 14, 4096),
    ],
    'spark': [
        (16, 3, 1024), (10, 18, 1024), (15, 2, 1024), (5, 14, 1024),
        (12, 6, 1024), (7, 13, 4096), (20, 1, 1024), (9, 19, 1024),
        (11, 4, 1024), (8, 17, 65536),
    ],
    'spark19': [
        (18, 1, 64), (10, 15, 4096), (12, 6, 512), (9, 13, 4096),
        (17, 3, 512), (4, 19, 512), (14, 2, 64), (8, 11, 4096),
        (16, 7, 4096),
    ],
}


def read_start(path, recipe='primary'):
    rows = []
    for line in path.read_text().splitlines():
        fields = line.partition('#')[0].split()
        if fields:
            rows.append([Fraction(value) for value in fields])
    lower_size = 9 if recipe == 'spark19' else 10
    if len(rows) != 10 + lower_size or any(len(row) != 5 for row in rows):
        raise ValueError(f'expected {10 + lower_size} input rows of four coordinates and a height')
    labels = [row[-1] for row in rows]
    if labels != [1] * 10 + [-1] * lower_size:
        raise ValueError(f'expected ten upper rows followed by {lower_size} lower rows')

    # For spark19 use the separately checked, rounded seed. Multiplication
    # and nearest-integer rounding (ties to even) are exact on Fraction.
    # The older recipes clear denominators without rounding.
    # Center the resulting integral coordinates on each base.
    # The offset at height t = ±1 extends affinely in t, so the four column
    # operations and unchanged height together form an invertible affine map.
    points = [[] for row in rows]
    for col in range(4):
        if recipe == 'spark19':
            values = [round(row[col] * 3293) for row in rows]
        else:
            scale = lcm(*(row[col].denominator for row in rows))
            values = [int(row[col] * scale) for row in rows]
        offsets = {}
        for sign in (-1, 1):
            group = [value for value, label in zip(values, labels) if label == sign]
            offsets[sign] = (max(group) + min(group)) // 2
        if recipe == 'spark19':
            # Put the mean of the two base centroids near zero. The exact
            # dependence in the polar certificate checks the interior point.
            centroid = sum(Fraction(value - offsets[label], 2 * labels.count(label))
                           for value, label in zip(values, labels))
            for sign in offsets:
                offsets[sign] += round(centroid)
        for point, value, label in zip(points, values, labels):
            point.append(value - offsets[label])
    return [p + [int(label)] for p, label in zip(points, labels)]


def lift(points, split_row, moved_row, height):
    split, moved = split_row - 1, moved_row - 1
    if points[split][-1] != -points[moved][-1]:
        raise ValueError('the suspended and perturbed vertices must be on opposite bases')
    # Embed old points at z = 0, replace the split point by the endpoints of
    # [-height, height] in z, then move one opposite point from z = 0 to z = 1.
    z = [0] * len(points)
    z[split] = -height
    z[moved] = 1
    lifted = [p[:-1] + [h, p[-1]] for p, h in zip(points, z)]
    lifted.append(points[split][:-1] + [height, points[split][-1]])
    return lifted


def write_points(path, points):
    # Last coordinate is geometric height. The separate last field labels the base.
    path.write_text(''.join(' '.join(map(str, p + [p[-1]])) + '\n' for p in points))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('input', type=Path, help='original 19- or 20-point certificate')
    parser.add_argument('output', type=Path, help='lifted vertex certificate to write')
    parser.add_argument('--recipe', choices=RECIPES, default='primary')
    parser.add_argument('--steps-dir', type=Path, help='also write the starting and intermediate dimensions')
    args = parser.parse_args()
    points = read_start(args.input, args.recipe)
    if args.steps_dir:
        args.steps_dir.mkdir(parents=True, exist_ok=True)
        write_points(args.steps_dir / 'd5.txt', points)
    for step in RECIPES[args.recipe]:
        points = lift(points, *step)
        if args.steps_dir:
            write_points(args.steps_dir / f'd{len(points[0])}.txt', points)
    write_points(args.output, points)


if __name__ == '__main__':
    main()
