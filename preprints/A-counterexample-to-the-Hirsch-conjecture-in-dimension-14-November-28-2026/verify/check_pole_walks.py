"""Count pole walks from the inequalities using only the vertices reached.

For a simple polytope with complementary poles, a d-edge pole walk must
increase the tight-row overlap at every edge. Use check_diameter.py for a
global check of simplicity. --enter-only also allows target-for-target swaps.
"""
import argparse
from fractions import Fraction
from math import gcd, lcm
from pathlib import Path


def dictionary(rows, basis):
    """Slack of each row as (denominator, constant, coefficients of basis slacks)."""
    d = len(basis)
    aug = [[Fraction(x) for x in rows[i]] +
           [Fraction(k == j) for k in range(d)] for j, i in enumerate(basis)]
    for k in range(d):
        pivot = next(j for j in range(k, d) if aug[j][k])
        aug[k], aug[pivot] = aug[pivot], aug[k]
        aug[k] = [x / aug[k][k] for x in aug[k]]
        for j in range(d):
            if j != k and aug[j][k]:
                a = aug[j][k]
                aug[j] = [x - a * y for x, y in zip(aug[j], aug[k])]
    inverse_columns = list(zip(*(v[d:] for v in aug)))
    table = []
    for a in rows:
        linear = [sum(x * y for x, y in zip(a, col)) for col in inverse_columns]
        coeff = [1 - sum(linear), *linear]
        den = lcm(*(v.denominator for v in coeff))
        table.append([den, *(int(v * den) for v in coeff)])
    assert {i for i, (_, c, *_) in enumerate(table) if c == 0} == set(basis)
    assert all(r[1] >= 0 for r in table)
    return table


def exchange(table, col, q):
    """Solve the entering row for the departing slack and substitute everywhere."""
    result = []
    for r in table:
        h = -r[0] * q[col]
        coeff = [r[col] * b - a * q[col] for a, b in zip(r[1:], q[1:])]
        coeff[col - 1] = -r[col] * q[0]
        g = gcd(h, *coeff)
        result.append([h // g, *(v // g for v in coeff)])
    return result


def levels(rows, start, target, enter_only):
    # Cache outgoing edges only for the optional interpretation admitting cycles.
    initial = sum(1 << i for i in start)
    pending = {initial: (start, dictionary(rows, start))}
    front = {initial}
    prev = set()
    edges = {}
    counts = [1]
    while front:
        following = set()
        for active in front:
            if active in edges:
                following.update(edges[active])
                continue
            basis, table = pending.pop(active)
            adjacent = []
            for j, leave in enumerate(basis):
                if leave in target and not enter_only:
                    continue
                col = j + 2
                bounds = [(Fraction(r[1], -r[col]), i) for i, r in enumerate(table)
                          if r[1] > 0 and r[col] < 0]
                step, enter = min(bounds)
                assert step > 0 and sum(t == step for t, _ in bounds) == 1
                if enter not in target:
                    continue
                new = active ^ (1 << leave) ^ (1 << enter)
                adjacent.append(new)
                if new not in pending and new not in edges:
                    other = basis[:j] + [enter] + basis[j + 1:]
                    pending[new] = (other, exchange(table, col, table[enter]))
            if enter_only:
                edges[active] = adjacent
            following.update(adjacent)
        counts.append(len(following))
        if following and (following == front or following == prev):
            period = 1 if following == front else 2
            return counts, period
        prev, front = front, following
    return counts, 0


def replay(rows, minus, plus, exchanges):
    tight = set(minus)
    least_slack = []
    overlaps = []
    for step in [None, *exchanges]:
        if step is not None:
            leave, enter = [int(x) - 1 for x in step.split(',')]
            assert leave in tight and 0 <= enter < len(rows) and enter not in tight
            tight.remove(leave)
            tight.add(enter)
        table = dictionary(rows, sorted(tight))
        least_slack.append(min(Fraction(r[1], r[0]) for i, r in enumerate(table) if i not in tight))
        overlaps.append(len(tight.intersection(plus)))
    assert tight == set(plus)
    print(f'{len(overlaps)} independent feasible bases; least inactive slack {min(least_slack)}')
    print('tight rows shared with the positive pole:', *overlaps)


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Run without -O so the vertex checks execute.')
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--start', choices=('both', 'minus', 'plus'), default='both')
    parser.add_argument('--enter-only', action='store_true',
                        help='allow one target row to replace another; stop when endpoint sets recur')
    parser.add_argument('--walk', help='replay a quoted list of one-based leave,enter pairs from the minus pole')
    parser.add_argument('files', nargs='+', type=Path)
    args = parser.parse_args()
    for filename in args.files:
        data = [list(map(int, s.split())) for s in Path(filename).read_text().splitlines()
                if s.strip() and not s.lstrip().startswith('#')]
        rows = [r[:-1] for r in data]
        d = len(rows[0])
        plus = [i for i, a in enumerate(rows) if a[-1] == 1]
        minus = [i for i, a in enumerate(rows) if a[-1] == -1]
        assert all(len(r) == d + 1 and r[-1] == 1 for r in data)
        assert len(plus) == len(minus) == d and len(rows) == 2 * d
        if args.walk:
            replay(rows, minus, plus, args.walk.split())
            continue
        if len(args.files) > 1:
            print(filename.name)
        for start, target, tag in [(minus, plus, 'minus'), (plus, minus, 'plus')]:
            if args.start not in ('both', tag):
                continue
            counts, period = levels(rows, start, set(target), args.enter_only)
            print('from -e_d:' if tag == 'minus' else 'from e_d:', *counts, flush=True)
            if period:
                print(f'endpoint sets repeat with period {period}')
