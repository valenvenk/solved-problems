#!/usr/bin/env python3
"""Produce the untrusted point and adjacency witnesses used by Polytope15Finite.

The incremental hull supplies affine slacks on all 30 points. Recover the
homogeneous polar coordinates by interpolating on one fixed affine basis.
Lean independently checks the coordinates, the incidences and the levels.
"""
from fractions import Fraction
from math import gcd, lcm
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "verify"))
from check_polar15 import load
from verify_polytope15 import basis, boundary


def inverse(matrix):
    n = len(matrix)
    a = [list(map(Fraction, row)) + [Fraction(int(i == j)) for j in range(n)]
         for i, row in enumerate(matrix)]
    for j in range(n):
        k = next(k for k in range(j, n) if a[k][j])
        a[j], a[k] = a[k], a[j]
        p = a[j][j]
        a[j] = [x / p for x in a[j]]
        for k in range(n):
            if k != j and a[k][j]:
                p = a[k][j]
                a[k] = [x - p*y for x, y in zip(a[k], a[j])]
    return [r[n:] for r in a]


def records():
    rows = load(HERE.parent / "certs/codex_polytope15_facets.txt")
    lifted = [r + [1] for r in rows]
    frame = basis(lifted)
    inv = inverse([lifted[i] for i in frame])
    scale = lcm(*(a.denominator for r in inv for a in r))
    sparse = [[(i, int(a*scale)) for i, a in zip(frame, r) if a] for r in inv]
    hull = boundary(lifted)
    start = sum(1 << i for i, row in enumerate(rows) if row[-1] == 1)
    masks = [start]
    index = {start: 0}
    level = [0]
    for pos, mask in enumerate(masks):
        active = [i for i in range(30) if mask & (1 << i)]
        inactive_bits = [1 << i for i in range(30) if not mask & (1 << i)]
        neighbors = []
        for i in active:
            ridge = mask ^ (1 << i)
            neighbor, = (ridge | b for b in inactive_bits if ridge | b in hull)
            if neighbor not in index:
                index[neighbor] = len(masks)
                masks.append(neighbor)
                level.append(level[pos] + 1)
            neighbors.append(index[neighbor])
        slacks = hull[mask]
        coeffs = [sum(c * slacks[i] for i, c in r) for r in sparse]
        div = gcd(*coeffs)
        nums = [-a // div for a in coeffs[:-1]]
        den = coeffs[-1] // div
        assert den > 0
        yield [den, *nums, mask, level[pos], *neighbors]


def encode(n, width):
    # Digits 0,...,63 are the printable ASCII characters !,...,`.
    assert 0 <= n < 64**width
    return "".join(chr(33 + ((n >> (6*k)) & 63)) for k in range(width))


def write_table(rows, dest):
    dictionary = sorted({x for row in rows for x in row[:16]})
    index = {x: i for i, x in enumerate(dictionary)}
    (dest / "Polytope15FiniteIntegers.txt").write_text("\n".join(map(str, dictionary)) + "\n")
    with (dest / "Polytope15FiniteTable.txt").open("w") as f:
        for data in rows:
            den, *nums = data[:16]
            mask, layer, *neighbors = data[16:]
            active = [i for i in range(30) if mask & (1 << i)]
            assert len(active) == len(neighbors) == 15
            line = "".join(encode(index[x], 3) for x in [den, *nums])
            line += encode(mask, 5) + encode(layer, 1)
            line += "".join(encode(i, 1) for i in active)
            line += "".join(encode(i, 3) for i in neighbors)
            f.write(line + "\n")


if __name__ == "__main__":
    write_table(list(records()), HERE)
