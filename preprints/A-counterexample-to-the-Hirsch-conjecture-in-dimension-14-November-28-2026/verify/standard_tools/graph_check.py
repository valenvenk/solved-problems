#!/usr/bin/env python3
"""The graph of a simple polytope from the output of lrs or of cdd, and its diameter.

  graph_check.py lrs FACETS_FILE FILE.out                      FILE.out: output of lrs with the option "incidence"
  graph_check.py cdd FACETS_FILE FILE.ext FILE.ead FILE.ecd    the generator, adjacency and incidence files of cdd

FACETS_FILE is the file of inequalities that to_ine.py read: n inequalities a.x <= rhs in d unknowns, as integers.
The tool got the file that to_ine.py wrote from it. FILE.out is the named output file of  lrs FILE.ine FILE.out
(not the text that lrs prints on the screen). The tool supplies candidate points. This program requires:
  - the list is in dimension d, is not empty, and has points only: no ray and no line;
  - every listed point satisfies all n inequalities, and the inequalities that hold with equality at it (computed
    here with exact integers) are the ones that the tool lists for it;
  - every point lies on exactly d inequalities, no two points on the same d, and every inequality is used;
  - every d - 1 of the tight inequalities of a point are tight at exactly one other listed point.
Then the listed points are all the vertices of the solution set, the set is a bounded simple polytope, and two
vertices are joined by an edge exactly when they share d - 1 tight inequalities (README.md has the argument). The
program builds the graph by this rule, requires for cdd that the neighbours that cdd lists are the same, and runs a
breadth-first search from every vertex. The exit code is 0 only if the diameter is larger than n - d.
Python 3.9 or later, standard library only.
"""
import math
import re
import sys
from operator import mul

from to_ine import read_inequalities

NUMBER = re.compile(r'-?[0-9]+(?:/0*[1-9][0-9]*)?')        # an integer or a fraction p/q, as lrs and cdd print them
# a vertex or ray record of lrs up to the count I#k; a ray has a star at one index
VERTEX_LINE = re.compile(r'V#([0-9]+) R#([0-9]+) B#[0-9]+ h=[0-9]+ facets((?: +[0-9]+\*?)+)(?: +:((?: +[0-9]+)+))? +I#([0-9]+) .*')


def fail(message):
    print('FAIL: ' + message)
    sys.exit(1)


def tight_rows(entries, rows, tool):
    """The inequalities (numbered from 1) that hold with equality at the point given by the row  1 v_1 ... v_d.

    In the output of both tools a point is a row that starts with 1, and a ray is a row that starts with 0. The
    point is multiplied by the common denominator of its coordinates, so all arithmetic is in integers.
    """
    d = len(rows[0]) - 1
    if len(entries) != d + 1 or not all(NUMBER.fullmatch(e) for e in entries):
        fail('%s: expected a point row  1 v_1 ... v_%d  with %d rational coordinates, found: %s'
             % (tool, d, d, ' '.join(entries)[:80]))
    if entries[0] == '0':
        fail('%s lists a row that starts with 0 (a ray): the solution set is not bounded' % tool)
    if entries[0] != '1':
        fail('%s: expected the first entry 1 of a point row, found %s' % (tool, entries[0][:40]))
    parts = [e.split('/') for e in entries]
    scale = math.lcm(*(int(p[1]) for p in parts if len(p) == 2))
    x = [int(p[0]) * (scale // int(p[1])) if len(p) == 2 else int(p[0]) * scale for p in parts]
    tight = set()
    for i, row in enumerate(rows, 1):               # row = (rhs, -a_1, ..., -a_d); the slack is rhs - a.v
        slack = sum(map(mul, row, x))
        if slack < 0:
            fail('%s lists a point that violates inequality %d' % (tool, i))
        if slack == 0:
            tight.add(i)
    return frozenset(tight)


def read_lrs(path, rows):
    """The sets of tight inequalities of the vertices that lrs lists. Every line of the file must have its place.

    lrs writes: comment lines (they start with *) and the name of the input; the line V-representation; a line
    "linearity ..." if the solution set contains a whole line; begin; the header  ***** d+1 rational;  then for
    each vertex a record  V#i R#0 B#.. h=.. facets c_1 ... c_d [: e_1 ...] I#k ...  and a row with the point;
    end; a line  *Totals: vertices=.. rays=.. bases=.. ...;  comment lines. The c_i are the cobasis: d input
    inequalities that define the vertex. With the option "incidence" lrs adds, after a colon, the other input
    inequalities that contain the vertex, and k is the number of all of them. A ray has a starred index and a row
    that starts with 0.
    """
    d = len(rows[0]) - 1
    lines = [line.rstrip() for line in open(path).read().split('\n')]
    if any(line.split()[:1] == ['linearity'] for line in lines):
        fail('lrs reports a linearity: the solution set contains a whole line')
    if any(lines.count(word) != 1 for word in ('V-representation', 'begin', 'end')):
        fail('the output of lrs is not complete: it must have each of the lines V-representation, begin, end once')
    start, begin, end = (lines.index(word) for word in ('V-representation', 'begin', 'end'))
    before, after = lines[:start], lines[end + 1:]
    totals_lines = [line for line in after if line.split()[:1] == ['*Totals:']]
    if (begin != start + 1 or end < begin + 2 or len(totals_lines) != 1
            or sum(not line.startswith('*') for line in before) > 1
            or any(line.split()[:1] == ['*Totals:'] for line in before)
            or any(line and not line.startswith('*') for line in after)):
        fail('the output of lrs does not have the form: comments and one name, V-representation, begin, the list, '
             'end, comments with one totals line')
    m = re.fullmatch(r'\*\*\*\*\* ([0-9]+) rational', lines[begin + 1])
    if not m:
        fail('the list of lrs does not start with the header  ***** %d rational' % (d + 1))
    if int(m.group(1)) != d + 1:
        fail('lrs worked in dimension %d, not in dimension %d' % (int(m.group(1)) - 1, d))
    body, tight = lines[begin + 2:end], []
    for k in range(0, len(body), 2):
        m = VERTEX_LINE.fullmatch(body[k])
        if not m:
            fail('the list of lrs has a row that belongs to no vertex record: ' + body[k].strip()[:80])
        if '*' in m.group(3):
            fail('lrs reports a ray: the solution set is not bounded')
        labels = [int(label) for label in (m.group(3) + ' ' + (m.group(4) or '')).split()]
        listed = frozenset(labels)
        if (int(m.group(1)) != k // 2 + 1 or int(m.group(2)) != 0
                or len(labels) != int(m.group(5)) or len(listed) != len(labels)):
            fail('record %d of lrs does not have the number V#%d, the ray count R#0 and I# different inequalities: %s'
                 % (k // 2 + 1, k // 2 + 1, body[k][:80]))
        if k + 1 == len(body) or tight_rows(body[k + 1].split(), rows, 'lrs') != listed:
            fail('the inequalities that are tight at point %d are not the ones that lrs lists for it' % (k // 2 + 1))
        tight.append(listed)
    fields = totals_lines[0].split()[1:]
    if not all(re.fullmatch(r'[a-z_+]+=[0-9]+', f) for f in fields) or len(set(f.split('=')[0] for f in fields)) != len(fields):
        fail('a totals line of lrs that this program cannot read: ' + ' '.join(fields)[:80])
    totals = dict((f.split('=')[0], int(f.split('=')[1])) for f in fields)
    if 'vertices' not in totals or 'rays' not in totals or 'bases' not in totals:
        fail('the totals line of lrs does not count vertices, rays and bases')
    if totals['rays'] != 0 or totals.get('linearities', 0) != 0:
        fail('lrs reports rays or a linearity: the solution set is not bounded')
    if totals['vertices'] != len(tight):
        fail('the totals line of lrs counts %d vertices; %d are listed' % (totals['vertices'], len(tight)))
    return tight


def cdd_block(path, name, title):
    """The header line and the records between "begin" and "end" of a cdd file, split into fields.

    Before "begin" the file must have the lines of TITLE and nothing else but comments (they start with *); after
    "end" only comments.
    """
    lines = [line.split() for line in open(path)]
    if lines.count(['begin']) != 1 or lines.count(['end']) != 1 or lines.index(['begin']) + 1 >= lines.index(['end']):
        fail('the %s file of cdd is not complete' % name)
    begin, end = lines.index(['begin']), lines.index(['end'])
    before = [line for line in lines[:begin] if line and not line[0].startswith('*')]
    if any(line[0] == 'linearity' for line in before):
        fail('cdd reports a linearity: the solution set contains a whole line')
    if before != [t.split() for t in title] or any(line and not line[0].startswith('*') for line in lines[end + 1:]):
        fail('the %s file of cdd does not have the lines "%s" before its list, or it has lines after "end"'
             % (name, '", "'.join(title)))
    return lines[begin + 1], lines[begin + 2:end]


def read_cdd_points(path, rows):
    """The sets of tight inequalities of the generators in a cdd .ext file, computed from their coordinates.

    The file is a V-representation: a header  N d+1 rational  and N rows, 1 v_1 ... v_d for a point and
    0 r_1 ... r_d for a ray. A line "linearity" names generators of lines that lie in the solution set.
    """
    d = len(rows[0]) - 1
    header, records = cdd_block(path, 'generator', ['ext_file: Generators', 'V-representation'])
    if header != [str(len(records)), str(d + 1), 'rational']:
        fail('the generator file of cdd announces "%s"; it has %d rows, and the dimension is %d'
             % (' '.join(header), len(records), d))
    return [tight_rows(record, rows, 'cdd') for record in records]


def read_cdd_lists(path, name, title, count, universe):
    """The sets of a cdd .ead or .ecd file: after a header  N M,  one record  i k : j_1 ... j_k  for i = 1 ... N.

    M is the number of things that a record can name: N generators in the adjacency file; in the incidence file
    the input inequalities and one more row, which cdd adds for an input with a right side that is not zero.
    """
    header, records = cdd_block(path, name, [title])
    if header != [str(count), str(universe)] or len(records) != count:
        fail('the %s file of cdd does not have the header  %d %d  and one record for each of the %d points'
             % (name, count, universe, count))
    sets = []
    for i, record in enumerate(records, 1):
        if (len(record) < 3 or record[0] != str(i) or record[2] != ':'
                or not all(re.fullmatch('-?[0-9]+', f) for f in record[1:2] + record[3:])):
            fail('record %d of the %s file of cdd is not of the form  i k : j_1 ... j_k' % (i, name))
        k, elements = int(record[1]), [int(f) for f in record[3:]]
        if k < 0:
            # cdd writes the complement of a set that has more than half of all possible elements
            fail('cdd wrote a complement list; this program does not read that form')
        if len(elements) != k or len(set(elements)) != k or not all(1 <= e <= universe for e in elements):
            fail('record %d of the %s file of cdd does not list %d different numbers from 1 to %d'
                 % (i, name, k, universe))
        sets.append(frozenset(elements))
    return sets


def graph_from_tight(tight, d):
    """Neighbours from shared tight inequalities. Every set of d - 1 must lie in exactly two vertices."""
    by_ridge = {}
    for v, s in enumerate(tight):
        for r in s:
            by_ridge.setdefault(s - {r}, []).append(v)
    nbr = [[] for _ in tight]
    for vs in by_ridge.values():
        if len(vs) != 2:
            fail('an edge direction with %d vertices on it (2 expected)' % len(vs))
        nbr[vs[0]].append(vs[1])
        nbr[vs[1]].append(vs[0])
    return [sorted(a) for a in nbr]


def distances(nbr):
    """Number of ordered pairs at each distance, by breadth-first search from every vertex with bit sets."""
    n = len(nbr)
    reach = [1 << v for v in range(n)]              # reach[v]: the vertices at distance <= k from v
    full = (1 << n) - 1
    counts = []
    while any(r != full for r in reach):
        new = []
        for v in range(n):
            r = reach[v]
            for u in nbr[v]:
                r |= reach[u]
            new.append(r)
        gained = sum(bin(a ^ b).count('1') for a, b in zip(new, reach))
        if gained == 0:
            fail('the graph is not connected')
        counts.append(gained)
        reach = new
    return counts


def main():
    args = [a for a in sys.argv[1:] if a != '--sets']
    if len(args) < 2 or (args[0], len(args)) not in (('lrs', 3), ('cdd', 5)):
        fail('usage: graph_check.py lrs FACETS_FILE FILE.out   or   '
             'graph_check.py cdd FACETS_FILE FILE.ext FILE.ead FILE.ecd')
    rows = read_inequalities(args[1])
    d, n_facets = len(rows[0]) - 1, len(rows)
    if args[0] == 'lrs':
        tight = read_lrs(args[2], rows)
    else:
        tight = read_cdd_points(args[2], rows)
        incidence = read_cdd_lists(args[4], 'incidence', 'ecd_file: Incidence of generators and inequalities',
                                   len(tight), n_facets + 1)
        if incidence != tight:
            fail('the inequalities that are tight at a point are not the ones that cdd lists for it')
    if not tight:
        fail('the tool lists no vertex')
    if any(len(s) != d for s in tight):
        fail('a vertex lies on %d inequalities, not on %d: the polytope is not simple'
             % (next(len(s) for s in tight if len(s) != d), d))
    if len(set(tight)) != len(tight):
        fail('two listed vertices lie on the same %d inequalities' % d)
    used = set().union(*tight)
    if used != set(range(1, n_facets + 1)):
        fail('the tight inequalities are %d, not all %d: some inequality is not a facet' % (len(used), n_facets))
    nbr = graph_from_tight(tight, d)
    if any(len(a) != d for a in nbr):
        fail('a vertex does not have %d neighbours' % d)
    if args[0] == 'cdd':
        adjacency = read_cdd_lists(args[3], 'adjacency', 'ead_file: Adjacency of generators', len(tight), len(tight))
        listed = [sorted(v - 1 for v in s) for s in adjacency]
        if listed != nbr:
            fail('the neighbours that cdd lists are not the neighbours from shared tight inequalities')
    counts = distances(nbr)
    diameter = len(counts)
    print('route: %s' % args[0])
    print('input: %d inequalities in dimension %d' % (n_facets, d))
    print('vertices %d, each on exactly %d inequalities and with %d neighbours; edges %d'
          % (len(nbr), d, d, sum(map(len, nbr)) // 2))
    print('facets %d (every inequality is tight at some vertex)' % n_facets)
    print('pairs by distance: ' + ' '.join('%d:%d' % (k + 1, c // 2) for k, c in enumerate(counts)))
    top = counts[-1] // 2
    print('diameter %d, attained by %d %s; Hirsch bound %d - %d = %d'
          % (diameter, top, 'pair' if top == 1 else 'pairs', n_facets, d, n_facets - d))
    if '--sets' in sys.argv:                        # the family of tight sets, to compare two routes
        import hashlib
        text = '\n'.join(sorted(' '.join(map(str, sorted(s))) for s in tight))
        print('sha256 of the sorted list of tight sets: ' + hashlib.sha256(text.encode()).hexdigest())
    if diameter > n_facets - d:
        print('PASS: the diameter exceeds the Hirsch bound')
    else:
        fail('the diameter does not exceed the Hirsch bound')


main()
