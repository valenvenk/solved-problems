"""The vertex list in the output of lrs for an inequality file, checked against the inequalities (used by
lrs_distance.py). Standard library only.

WHAT IS READ. The transcript of lrs on the inequalities (a V-representation): the first line "begin" that is
followed by a line "***** n rational" opens the list, the next line "end" closes it. Inside the list, every
numeric row must be a vertex " 1 x1 ... xd" (exact rational coordinates); a numeric row of another form (a ray
" 0 ...", a wrong length) is an error. A numeric row consists entirely of ASCII integer or fraction tokens,
with an optional leading minus and a positive denominator. Other spellings are ignored. Use vertex-enumeration
output without interleaved diagnostic traces.

WHAT IS IGNORED. Everything else: the name of the input, comments, the records "V#..." that the option
printcobasis adds, the totals, and all lines outside the list. The bookkeeping of lrs is NOT validated, and an
altered transcript with the same points passes. The conclusion does not depend on it:

WHAT IS CHECKED, in exact arithmetic, with the inequalities of the FILE:
  - the file is an integer system with two poles (d different row numbers each);
  - every point of the list satisfies every inequality, and exactly d rows are tight at it;
  - no two points have the same tight rows; no three points share d - 1 tight rows; every point has exactly d
    neighbours in the list (two points are neighbours if they share d - 1 tight rows); the graph is connected;
  - both poles are among the points, and the two pole supports are disjoint.
`load` returns the graph only if all of this holds; otherwise it raises LrsError (also when a file cannot be
read or unpacked).

WHY THIS IS ENOUGH. Let v be a point of such a list, with tight rows T and the matrix A of these d rows. Each of
the d sets T - {r} is shared with at most one other point; the tight sets are distinct and v has d neighbours,
so for each tight row there is exactly one neighbour w_r that releases that row while keeping the others tight.
Then A (w_r - v) = -c_r e_r with c_r > 0, because w_r is feasible and row r is not tight at it. These d images
are a basis, so A is invertible, and the differences w_r - v generate the inverse image of the negative
orthant, which contains every feasible displacement from v. Now take any linear function and a point v of the
list where it is largest on the list: it does not increase along the d differences, hence along no feasible
displacement from v, hence it is largest at v on the whole polyhedron. By separation the polyhedron is the
convex hull of the list. So it is bounded and the list is its whole vertex set (each listed point is a vertex by
its d independent tight rows); it has full dimension, every vertex is simple, the d edges at v go to the d
neighbours, and two vertices are adjacent exactly if they share d - 1 tight rows. Nothing is taken from lrs on
trust; its output is used as a list of candidate points.
"""
import gzip
import json
import re
import zlib
from decimal import Decimal
from collections import defaultdict, deque
from fractions import Fraction


class LrsError(Exception):
    pass


def _no_duplicate_keys(pairs):
    seen = {}
    for k, v in pairs:
        if k in seen:
            raise LrsError(f'duplicate key {k}')
        seen[k] = v
    return seen


def _no_float(text):
    raise LrsError('a decimal number in the inequality file')


def load_system(path):
    try:
        w = json.loads(open(path).read(), object_pairs_hook=_no_duplicate_keys, parse_float=_no_float, parse_int=_int)
        M, b, S, T = w['lhs'], w['rhs'], w['start_rows'], w['target_rows']
    except (OSError, ValueError, KeyError, TypeError) as e:
        raise LrsError(f'cannot read the inequality file: {e}')
    if not (type(M) is list and M and type(M[0]) is list and M[0]):
        raise LrsError('no rows')
    m, d = len(M), len(M[0])
    if not (type(b) is list and len(b) == m and all(type(x) is int for x in b)
            and all(type(r) is list and len(r) == d and all(type(x) is int for x in r) for r in M) and m > d):
        raise LrsError('lhs and rhs are not an integer system of m rows and d columns')
    for rows in (S, T):
        if not (type(rows) is list and len(rows) == d and all(type(i) is int and 0 <= i < m for i in rows)
                and len(set(rows)) == d):
            raise LrsError('a pole is not a list of d different row numbers')
    return M, b, frozenset(S), frozenset(T)


def load(ext_path, system_path):
    """Returns (M, b, vertices as frozensets of tight rows, adjacency dict, start, target)."""
    M, b, start, target = load_system(system_path)
    m, d = len(M), len(M[0])
    try:
        # lrs echoes the name of the input as bytes; they need not be text in any encoding
        mode = dict(encoding='ascii', errors='surrogateescape')
        text = (gzip.open(ext_path, 'rt', **mode) if str(ext_path).endswith('.gz') else open(ext_path, **mode)).read()
    except (OSError, EOFError, zlib.error, UnicodeDecodeError) as e:
        raise LrsError(f'the transcript cannot be read: {e}')
    lines = text.split('\n')
    first = next((k for k in range(len(lines) - 1) if lines[k].strip() == 'begin'
                  and re.fullmatch(r'\*{5}\s+\d+\s+rational\s*', lines[k + 1])), None)
    if first is None:
        raise LrsError('no line "begin" that is followed by a line "***** n rational"')
    last = next((k for k in range(first + 2, len(lines)) if lines[k].strip() == 'end'), None)
    if last is None:
        raise LrsError('no line "end" after the list of points')
    verts = []
    for k in range(first + 2, last):
        line = lines[k]
        if not _is_numbers(line):
            continue                                   # a comment or a record of lrs: not read
        point = [Fraction(*map(_int, x.split('/'))) for x in line.split()]
        if len(point) != d + 1 or point[0] != 1:
            raise LrsError(f'a line of numbers that is not a vertex with {d} coordinates (line {k + 1})')
        den = 1
        for x in point[1:]:
            den = den * x.denominator // _gcd(den, x.denominator)
        num = [int(x * den) for x in point[1:]]
        tight = set()
        for r in range(m):
            v = sum(a * t for a, t in zip(M[r], num))
            if v > b[r] * den:
                raise LrsError(f'a point of the list violates row {r} of the inequality file (line {k + 1})')
            if v == b[r] * den:
                tight.add(r)
        if len(tight) != d:
            raise LrsError(f'{len(tight)} rows are tight at a point, not {d} (line {k + 1})')
        verts.append(frozenset(tight))
    if not verts:
        raise LrsError('the list has no point')
    if len(set(verts)) != len(verts):
        raise LrsError('two points with the same tight rows')
    ridges = defaultdict(list)
    for v in verts:
        for x in v:
            ridges[v - {x}].append(v)
    adj = {v: [] for v in verts}
    for g in ridges.values():
        if len(g) > 2:
            raise LrsError('more than two points share d - 1 tight rows')
        if len(g) == 2:
            adj[g[0]].append(g[1]); adj[g[1]].append(g[0])
    if any(len(a) != d for a in adj.values()):
        raise LrsError(f'a point does not have {d} neighbours in the list: the list is not a whole vertex set')
    if start not in adj or target not in adj or start & target:
        raise LrsError('the poles are not two vertices without a common row')
    seen = {start}; queue = deque([start])
    while queue:
        for u in adj[queue.popleft()]:
            if u not in seen:
                seen.add(u); queue.append(u)
    if len(seen) != len(verts):
        raise LrsError('the graph is not connected')
    return M, b, verts, adj, start, target


def _is_numbers(line):
    """True for a numeric row: one or more tokens, each an ASCII integer or a fraction p/q with an optional
    leading minus and a positive denominator (a point or a ray of lrs)."""
    words = line.split()
    return bool(words) and all(re.fullmatch(r'-?[0-9]+(?:/0*[1-9][0-9]*)?', w) for w in words)


def _int(piece):
    """An integer from its decimal digits, of any length (int() refuses very long strings)."""
    return int(Decimal(piece))


def _gcd(a, b):
    while b:
        a, b = b, a % b
    return a


def bfs(adj, source):
    dist = {source: 0}; queue = deque([source])
    while queue:
        v = queue.popleft()
        for u in adj[v]:
            if u not in dist:
                dist[u] = dist[v] + 1; queue.append(u)
    return dist


def all_pairs(verts, adj):
    """(diameter, the unordered pairs at that distance, the number of ordered pairs at each distance). reach[i]
    holds the vertices within k steps of vertex i as the bits of one integer."""
    index = {v: i for i, v in enumerate(verts)}
    nb = [[index[u] for u in adj[v]] for v in verts]
    n = len(verts)
    full = (1 << n) - 1
    reach = [1 << i for i in range(n)]
    hist = [n]
    before = None
    while not all(r == full for r in reach):
        new = []
        for i in range(n):
            r = reach[i]
            for j in nb[i]:
                r |= reach[j]
            new.append(r)
        within = sum(bin(r).count('1') for r in new)
        hist.append(within - sum(hist))
        before, reach = reach, new
    k = len(hist) - 1
    pairs = []
    if before is not None:
        for i in range(n):
            miss = full & ~before[i]
            while miss:
                low = miss & -miss
                j = low.bit_length() - 1
                if i < j:
                    pairs.append((verts[i], verts[j]))
                miss ^= low
    return k, pairs, hist
