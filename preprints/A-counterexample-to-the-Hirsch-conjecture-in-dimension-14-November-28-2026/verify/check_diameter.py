#!/usr/bin/env python3
"""The whole graph of a simple polytope P = {x : a_i . x <= 1}, from its inequalities alone, in exact arithmetic:
all vertices, all edges, the distance between every pair of vertices, the diameter and the pairs that attain it.

usage: check_diameter.py FACETS_FILE [--pairs]

FACETS_FILE has one inequality on each line: d integers a_1 ... a_d and the right-hand side 1 (lines that start
with # are comments). Maximizing pairs are identified by tight rows; --pairs also prints their coordinates.
Python standard library only. The program imports nothing else from this repository. Exit code 0 only if every
check passes.

What is trusted and what is not.

  Step 1 (search, not trusted). Starting at the point e_d, exact pivots collect sets of d tight rows. This step
  only proposes a list of sets.

  Step 2 (the proof that the list is the vertex set and gives the graph). Two facts are checked for the list,
  with integers only:
   The list must be nonempty and its masks distinct and in range.
   (i)  for each listed set B the d rows of B are independent, and the point y_B with a_i . y_B = 1 for i in B
        satisfies a_k . y_B < 1 for every other row k. So y_B is a vertex of P on exactly d facets;
   (ii) for each listed B and each r in B, exactly one other listed set contains B - {r}.
  Why this is enough. The points of P with the d-1 rows of B - {r} tight lie on a line through y_B, and this is
  one of the d edges of P at y_B. By (ii) a second listed vertex is on this line, and by (i) a further row is
  tight there, so the edge is the segment between the two and has no other vertex. Hence every edge at a listed
  vertex ends at a listed vertex. To see completeness and boundedness directly, maximize any linear functional
  on the nonempty finite list. At a maximizer the d neighbour directions span the feasible cone with nonnegative
  coefficients: in the independent tight slacks each direction increases just one slack. Thus the maximizer
  maximizes the functional on P. Separation gives P = conv(list), and two vertices are adjacent exactly when
  they share d-1 tight rows.

  Step 3 (distances). Breadth-first search from all vertices at once, with one bit set for each vertex: after k
  rounds the set of vertex v holds the vertices at distance at most k from v.

  Step 4 (walks of d edges between e_d and -e_d, only when their tight rows are complementary). An edge exchanges
  one tight row. So a walk of d edges from one of these vertices to the other increases its count of tight rows shared with the far vertex at
  every edge. The program prints how many vertices such walks reach after 0, 1, 2, ... edges, from each side. If
  no vertex is left before d edges, no walk of d edges exists.
"""
import argparse
import sys
from fractions import Fraction


def fail(message):
    print('FAIL: ' + message)
    sys.exit(1)


def load(path):
    rows = []
    with open(path) as stream:
        for line in stream:
            fields = line.partition('#')[0].split()
            if fields:
                *a, rhs = map(int, fields)
                if rhs != 1:
                    fail('a right-hand side is not 1')
                rows.append(a)
    if not rows or not rows[0]:
        fail('expected at least one inequality in positive dimension')
    d = len(rows[0])
    if any(len(a) != d for a in rows):
        fail('rows of different lengths')
    return rows, d


def solve_rational(matrix, rhs_columns):
    """x with matrix x = rhs for each right-hand side; Gauss-Jordan with fractions; None if singular."""
    n = len(matrix)
    m = [[Fraction(v) for v in row] + [Fraction(c[i]) for c in rhs_columns] for i, row in enumerate(matrix)]
    for col in range(n):
        piv = next((r for r in range(col, n) if m[r][col] != 0), None)
        if piv is None:
            return None
        m[col], m[piv] = m[piv], m[col]
        inv = 1 / m[col][col]
        m[col] = [v * inv for v in m[col]]
        for r in range(n):
            if r != col and m[r][col] != 0:
                f = m[r][col]
                m[r] = [a - f * b for a, b in zip(m[r], m[col])]
    return [[m[i][n + j] for i in range(n)] for j in range(len(rhs_columns))]


def determinant(matrix):
    """Exact determinant of an integer matrix (fraction-free elimination)."""
    m = [row[:] for row in matrix]
    n = len(m)
    sign, prev = 1, 1
    for k in range(n - 1):
        if m[k][k] == 0:
            swap = next((r for r in range(k + 1, n) if m[r][k] != 0), None)
            if swap is None:
                return 0
            m[k], m[swap] = m[swap], m[k]
            sign = -sign
        for i in range(k + 1, n):
            for j in range(k + 1, n):
                m[i][j] = (m[i][j] * m[k][k] - m[i][k] * m[k][j]) // prev
        prev = m[k][k]
    return sign * m[n - 1][n - 1]


# ---------------------------------------------------------------------------------------------------- step 1
def search(rows, d):
    """Sets of d tight rows reached from e_d by exact pivots. Returns the list of bit masks."""
    n = len(rows)
    basis = [i for i in range(n) if rows[i][d - 1] == 1]
    other = [i for i in range(n) if rows[i][d - 1] != 1]
    if len(basis) != d:
        fail('the point e_d is not on exactly d rows')
    a_b = [rows[i] for i in basis]
    det = determinant(a_b)
    if det == 0:
        fail('the rows at e_d are dependent')
    big = abs(det)
    # a_k = sum_j g[k][j] a_basis[j]; then  big * s_k = c[k] + sum_j m[k][j] * s_basis[j]  for the slacks s = 1 - a.x
    transposed = [[a_b[i][j] for i in range(d)] for j in range(d)]
    g = solve_rational(transposed, [rows[k] for k in other])
    c, m = [], []
    for gk in g:
        ck = big * (1 - sum(gk))
        mk = [big * v for v in gk]
        if ck.denominator != 1 or any(v.denominator != 1 for v in mk):
            fail('the first dictionary is not integral')
        c.append(int(ck))
        m.append([int(v) for v in mk])
    if not c:
        fail('no row can bound an edge from the initial vertex')
    if min(c) <= 0:
        fail('e_d is not strictly inside the other rows')
    start = sum(1 << i for i in basis)
    seen = {start}
    queue = [(basis, other, big, c, m, start)]
    while queue:
        nxt = []
        for basis, other, big, c, m, mask in queue:
            for j in range(d):
                best = None
                for k in range(len(other)):
                    p = m[k][j]
                    if p < 0:                                   # this row limits the step along edge j
                        if best is None or c[k] * -m[best][j] < c[best] * -p:
                            best, tie = k, False
                        elif c[k] * -m[best][j] == c[best] * -p:
                            tie = True
                if best is None:
                    fail('an unbounded edge')
                if tie:
                    fail('two rows become tight together: the polytope is not simple')
                new_mask = mask ^ (1 << basis[j]) ^ (1 << other[best])
                if new_mask in seen:
                    continue
                seen.add(new_mask)
                p = m[best][j]
                new_big = -p
                c2, m2 = [], []
                for k in range(len(other)):
                    if k == best:
                        row = m[best][:]
                        row[j] = -big
                        c2.append(c[best]); m2.append(row)
                        continue
                    q = m[k][j]
                    ck, rem = divmod(new_big * c[k] + q * c[best], big)
                    if rem:
                        fail('a pivot is not integral')
                    row = [(new_big * m[k][i] + q * m[best][i]) // big for i in range(d)]
                    row[j] = -q
                    c2.append(ck); m2.append(row)
                basis2 = basis[:]; other2 = other[:]
                basis2[j], other2[best] = other[best], basis[j]
                nxt.append((basis2, other2, new_big, c2, m2, new_mask))
        queue = nxt
    return sorted(seen), start


# ---------------------------------------------------------------------------------------------------- step 2
def vertex_point(rows, d, tight):
    """The point with the rows of `tight` equal to 1, as (numerators, denominator > 0), or None if dependent.
    Fraction-free Gauss-Jordan on the d x (d+1) integer matrix [A_tight | 1]."""
    m = [rows[i] + [1] for i in tight]
    prev = 1
    for k in range(d):
        if m[k][k] == 0:
            swap = next((r for r in range(k + 1, d) if m[r][k] != 0), None)
            if swap is None:
                return None
            m[k], m[swap] = m[swap], m[k]
        pivot = m[k][k]
        for i in range(d):
            if i != k:
                f = m[i][k]
                m[i] = [(a * pivot - f * b) // prev for a, b in zip(m[i], m[k])]
        prev = pivot
    den = m[0][0]                       # after the last step every diagonal entry is the same number
    if any(m[i][i] != den for i in range(d)):
        fail('internal: the elimination did not end in a multiple of the identity')
    num = [m[i][d] for i in range(d)]
    if den < 0:
        den, num = -den, [-v for v in num]
    return num, den


def check_list(rows, d, masks):
    n = len(rows)
    if not masks or len(set(masks)) != len(masks):
        fail('expected a nonempty list of distinct row sets')
    for mask in masks:
        if mask < 0 or mask >> n:
            fail('row set contains an out-of-range row')
        tight = [i for i in range(n) if mask >> i & 1]
        if len(tight) != d:
            fail('a listed set does not have d rows')
        point = vertex_point(rows, d, tight)
        if point is None:
            fail('a listed set has dependent rows')
        num, den = point
        for k in range(n):
            value = sum(a * y for a, y in zip(rows[k], num))
            if mask >> k & 1:
                if value != den:
                    fail('internal: a tight row is not tight')
            elif value >= den:
                fail('a listed point violates an inequality or lies on a further row')
    # (ii): every set of d-1 rows of a listed set is in exactly two listed sets
    ridge = {}
    for index, mask in enumerate(masks):
        for i in range(n):
            if mask >> i & 1:
                ridge.setdefault(mask ^ (1 << i), []).append(index)
    if any(len(v) != 2 for v in ridge.values()):
        fail('a set of d-1 tight rows does not lie in exactly two listed sets')
    neighbours = [[] for _ in masks]
    for u, v in ridge.values():
        neighbours[u].append(v)
        neighbours[v].append(u)
    if any(len(set(nb)) != d for nb in neighbours):
        fail('a vertex does not have d different neighbours')
    return neighbours, len(ridge)


# ---------------------------------------------------------------------------------------------------- step 3
def bit_count(x):
    return x.bit_count() if hasattr(x, 'bit_count') else bin(x).count('1')


def all_distances(neighbours):
    """Number of unordered pairs at each distance, and the pairs at the largest distance."""
    count = len(neighbours)
    reach = [1 << v for v in range(count)]
    sizes = [1] * count
    by_distance = []
    while True:
        new = []
        for v in range(count):
            x = reach[v]
            for u in neighbours[v]:
                x |= reach[u]
            new.append(x)
        new_sizes = [bit_count(x) for x in new]
        gained = sum(new_sizes) - sum(sizes)
        if gained == 0:
            break
        if gained % 2:
            fail('internal: an odd number of ordered pairs')
        by_distance.append(gained // 2)
        last = [(v, new[v] & ~reach[v]) for v in range(count) if new_sizes[v] != sizes[v]]
        reach, sizes = new, new_sizes
    if any(s != count for s in sizes):
        fail('the graph is not connected')
    far = []
    for v, bits in last:
        while bits:
            low = bits & -bits
            u = low.bit_length() - 1
            if u > v:
                far.append((v, u))
            bits ^= low
    return by_distance, far


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('facets_file')
    parser.add_argument('--pairs', action='store_true', help='also print endpoint coordinates')
    args = parser.parse_args()
    rows, d = load(args.facets_file)
    n = len(rows)
    masks, start = search(rows, d)
    neighbours, edges = check_list(rows, d, masks)
    print('inequalities %d, dimension %d' % (n, d))
    print('vertices %d, each on exactly %d of the hyperplanes; edges %d' % (len(masks), d, edges))
    if any(not any(mask >> i & 1 for mask in masks) for i in range(n)):
        fail('a row is tight at no vertex')
    print('every inequality is tight at some vertex: %d facets' % n)
    index = {mask: i for i, mask in enumerate(masks)}
    layer = {index[start]: 0}
    frontier = [index[start]]
    sizes = [1]
    while frontier:
        nxt = []
        for v in frontier:
            for u in neighbours[v]:
                if u not in layer:
                    layer[u] = layer[v] + 1
                    nxt.append(u)
        if nxt:
            sizes.append(len(nxt))
        frontier = nxt
    print('layer sizes from e_d: ' + ' '.join(map(str, sizes)))
    by_distance, far = all_distances(neighbours)
    pairs = len(masks) * (len(masks) - 1) // 2
    if sum(by_distance) != pairs:
        fail('internal: the pairs do not add up')
    print('pairs of different vertices: %d' % pairs)
    print('pairs by distance: ' + ' '.join('%d:%d' % (k + 1, c) for k, c in enumerate(by_distance)))
    print('diameter %d, attained by %d pair%s' % (len(by_distance), len(far), '' if len(far) == 1 else 's'))
    opposite = sum(1 << i for i, row in enumerate(rows) if row[-1] == -1)
    if all(row[-1] >= -1 for row in rows) and opposite in index:
        pair = tuple(sorted((index[start], index[opposite])))
        print('the pair e_d, -e_d is %sat the largest distance' % ('' if pair in far else 'NOT '))
        if start & opposite == 0 and start | opposite == (1 << n) - 1:
            # Step 4. The level k holds the vertices with exactly k rows of the far vertex that are reached by k
            # edges, each of which increases the shared count.
            for near, target, a, b in ((opposite, start, '-e_d', 'e_d'), (start, opposite, 'e_d', '-e_d')):
                level, reached = {index[near]}, [1]
                while level:
                    k = len(reached)
                    level = {u for v in level for u in neighbours[v] if bit_count(masks[u] & target) == k}
                    reached.append(len(level))
                print('walks from %s increasing tight-row overlap with %s at each edge reach %s vertices after 0, 1, 2, ... edges'
                      % (a, b, ' '.join(map(str, reached))))
                exists = len(reached) - 1 > d
            print('%s walk of %d edges joins e_d and -e_d' % ('a' if exists else 'no', d))
    for v, u in far:
        line = []
        for w in (v, u):
            tight = [i + 1 for i in range(n) if masks[w] >> i & 1]
            line.append('rows ' + ' '.join(map(str, tight)))
        print('  pair: ' + '  |  '.join(line))
        if args.pairs:
            for w in (v, u):
                num, den = vertex_point(rows, d, [i for i in range(n) if masks[w] >> i & 1])
                print('    point: (' + ', '.join(str(Fraction(y, den)) for y in num) + ')')
    print('PASS')


if __name__ == '__main__':
    main()
