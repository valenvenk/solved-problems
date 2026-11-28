#!/usr/bin/env python3
"""Reproduce the ten rational lifts of either round-4 starting configuration."""

import argparse
from fractions import Fraction
from math import lcm
from pathlib import Path

# (row to suspend, opposite row to perturb, suspension half-height).
# One-based row numbers in the original 20-point certificate.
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
}


def read_start(path):
    rows = []
    for line in path.read_text().splitlines():
        fields = line.partition('#')[0].split()
        if fields:
            rows.append([Fraction(value) for value in fields])
    if len(rows) != 20 or any(len(row) != 5 for row in rows):
        raise ValueError('expected 20 input rows of four coordinates and a height')
    labels = [row[-1] for row in rows]
    if labels != [1] * 10 + [-1] * 10:
        raise ValueError('expected ten upper rows followed by ten lower rows')

    # Clear each coordinate's denominators and center its range on each base.
    # The offset at height t = ±1 extends affinely in t, so the four column
    # operations and unchanged height together form an invertible affine map.
    points = [[] for row in rows]
    for col in range(4):
        scale = lcm(*(row[col].denominator for row in rows))
        values = [int(row[col] * scale) for row in rows]
        offsets = {}
        for sign in (-1, 1):
            group = [value for value, label in zip(values, labels) if label == sign]
            offsets[sign] = (max(group) + min(group)) // 2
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
    parser.add_argument('input', type=Path, help='original 20-point certificate')
    parser.add_argument('output', type=Path, help='30-point certificate to write')
    parser.add_argument('--recipe', choices=RECIPES, default='primary')
    parser.add_argument('--steps-dir', type=Path, help='also write d5.txt through d15.txt')
    args = parser.parse_args()
    points = read_start(args.input)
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
