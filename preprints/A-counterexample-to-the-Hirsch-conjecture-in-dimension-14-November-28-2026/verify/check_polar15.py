#!/usr/bin/env python3
"""Walk the graph of a 14- or 15-dimensional polar from its inequalities.

This check specializes to simple polytopes given by integer rows a*x <= 1
with the designated pair at ±e_d. A tie in the ratio test is a failure.
No vertex list or facet graph is supplied.
"""
import argparse
from collections import Counter, deque
from fractions import Fraction
from pathlib import Path


def require(condition, message):
    if not condition:
        raise ValueError(message)


def load(path, dimension=15):
    rows, weights = [], []
    for line in path.read_text().splitlines():
        if line.startswith('# weights '):
            weights = list(map(int, line.split()[2:]))
        fields = line.partition('#')[0].split()
        if fields:
            *a, rhs = map(int, fields)
            require(rhs == 1 and a, 'expected a*x <= 1')
            rows.append(a)
    require(len(rows) == len(weights) == 2 * dimension and min(weights) > 0,
            'positive weights')
    require(all(len(row) == dimension and abs(row[-1]) == 1 for row in rows), 'bad normals')
    # Together with full rank below, this positive dependence puts the
    # origin strictly inside conv(rows), so the polar is bounded.
    require(all(sum(w*x for w, x in zip(weights, col)) == 0 for col in zip(*rows)),
            'invalid interior certificate')
    return rows


def initial_table(rows, active, inactive):
    # Express each inactive normal in the basis of active normals. Eliminate
    # the transposed matrix with all inactive normals as right-hand sides.
    d = len(active)
    m = [list(map(Fraction, col)) for col in zip(*(rows[i] for i in active + inactive))]
    determinant = 1
    for j in range(d):
        k = next((k for k in range(j, d) if m[k][j]), None)
        require(k is not None, 'active normals are dependent')
        m[j], m[k] = m[k], m[j]
        pivot = m[j][j]
        determinant *= abs(pivot)
        m[j] = [x / pivot for x in m[j]]
        for i in range(d):
            if i != j and m[i][j]:
                factor = m[i][j]
                m[i] = [x - factor*y for x, y in zip(m[i], m[j])]
    require(determinant.denominator == 1, 'nonintegral determinant')
    det = int(determinant)
    table = []
    for col in list(zip(*m))[d:]:
        scaled = [x * det for x in col]
        require(all(x.denominator == 1 for x in scaled), 'nonintegral minor')
        coeff = [int(x) for x in scaled]
        # With slacks s_i = 1-a_i*x, det*s_i = coeff*s_active + constant.
        table.append(coeff + [det - sum(coeff)])
    return table, det


def pivot(table, det, enter, j):
    # Solve the entering row for the j-th active slack and substitute.
    # Entries are signed Cramer determinants. The new common denominator
    # is the absolute entering coefficient, and the quotients are exact.
    row = table[enter]
    new_det = -row[j]
    new = []
    for k, a in enumerate(table):
        if k == enter:
            v = row[:]
            v[j] = -det
        else:
            v = []
            for x, y in zip(a, row):
                value, remainder = divmod(new_det*x + a[j]*y, det)
                require(remainder == 0, 'inexact pivot')
                v.append(value)
            v[j] = -a[j]
        new.append(v)
    return new, new_det


def walk(rows):
    top = tuple(i for i, a in enumerate(rows) if a[-1] == 1)
    bottom = tuple(i for i, a in enumerate(rows) if a[-1] == -1)
    d = len(rows[0])
    require(len(top) == len(bottom) == d, 'expected two simple designated vertices')
    table, det = initial_table(rows, top, bottom)
    start, goal = (sum(1 << i for i in group) for group in (top, bottom))
    queue = deque([(top, bottom, table, det, start, 0)])
    previous, layers = {start: None}, Counter()
    while queue:
        B, N, table, det, mask, depth = queue.popleft()
        require(all(a[-1] > 0 for a in table), 'vertex is not strictly simple')
        layers[depth] += 1
        for j, leave in enumerate(B):
            # Increase just the j-th active slack from zero. The first
            # inactive slack to vanish gives the opposite endpoint of this
            # edge. Independent active normals give exactly d edge directions.
            best = None
            tied = False
            for k, a in enumerate(table):
                if a[j] >= 0:
                    continue
                if best is None:
                    best = k
                    continue
                b = table[best]
                diff = a[-1]*(-b[j]) - b[-1]*(-a[j])
                if diff < 0:
                    best, tied = k, False
                elif diff == 0:
                    tied = True
            require(best is not None and not tied, 'unbounded edge or degenerate vertex')
            enter = N[best]
            nxt = mask ^ (1 << leave) ^ (1 << enter)
            if nxt in previous:
                continue
            previous[nxt] = mask
            active = B[:j] + (enter,) + B[j+1:]
            inactive = N[:best] + (leave,) + N[best+1:]
            new, scale = pivot(table, det, best, j)
            queue.append((active, inactive, new, scale, nxt, depth+1))
    # All neighbors were explored. Connectedness of the graph of a bounded
    # polytope makes the enumeration complete.
    require(goal in previous, 'opposite vertex missing')
    path = [goal]
    while previous[path[-1]] is not None:
        path.append(previous[path[-1]])
    path.reverse()
    exchanges = [((a & ~b).bit_length(), (b & ~a).bit_length()) for a, b in zip(path, path[1:])]
    return len(previous), [layers[i] for i in range(len(layers))], exchanges


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('inequalities', type=Path)
    parser.add_argument('--dimension', type=int, choices=(14, 15), default=15)
    args = parser.parse_args()
    try:
        count, layers, exchanges = walk(load(args.inequalities, args.dimension))
        require(len(exchanges) >= args.dimension + 1, f'distance below {args.dimension + 1}')
        print(f'POLAR {count} vertices, distance {len(exchanges)}')
        print('BFS layer sizes', *layers)
        print('Active inequality exchanges (leave, enter), one-based:', *exchanges)
    except (OSError, ValueError, ZeroDivisionError) as exc:
        raise SystemExit(f'REJECT {exc}')
