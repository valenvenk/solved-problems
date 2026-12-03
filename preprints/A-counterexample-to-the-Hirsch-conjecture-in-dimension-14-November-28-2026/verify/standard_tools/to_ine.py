#!/usr/bin/env python3
"""Write the input file of lrs or cdd for a polytope given by inequalities.

  to_ine.py FACETS_FILE lrs > FILE.ine      then:  lrs FILE.ine FILE.out
  to_ine.py FACETS_FILE cdd > FILE.ine      then:  scdd_gmp FILE.ine     (writes FILE.ext, FILE.ead, FILE.ecd)

FACETS_FILE: one inequality a.x <= rhs on each line, as integers a_1 ... a_d rhs; # starts a comment.
Both programs read the form  rhs - a.x >= 0, written as the row  rhs -a_1 ... -a_d.
"""
import re
import sys


def read_inequalities(path):
    """The rows (rhs, -a_1, ..., -a_d) of the file. Every row must have the same number of integers."""
    rows = []
    for number, line in enumerate(open(path), 1):
        fields = line.partition('#')[0].split()
        if not fields:
            continue
        if not all(re.fullmatch(r'[+-]?[0-9]+', f) for f in fields):
            sys.exit('FAIL: line %d of %s has a field that is not an integer' % (number, path))
        *a, rhs = map(int, fields)
        rows.append([rhs] + [-v for v in a])
    if not rows or len(rows[0]) < 2:
        sys.exit('FAIL: no inequalities in %s' % path)
    if any(len(row) != len(rows[0]) for row in rows):
        sys.exit('FAIL: the lines of %s do not all have %d integers' % (path, len(rows[0])))
    return rows


if __name__ == '__main__':
    rows = read_inequalities(sys.argv[1])
    # lrs, option incidence: for each vertex, the indices of all input inequalities that contain it
    options = {'lrs': 'incidence', 'cdd': 'adjacency\nincidence'}[sys.argv[2]]
    print('polytope\nH-representation\nbegin\n%d %d integer' % (len(rows), len(rows[0])))
    for row in rows:
        print(' '.join(map(str, row)))
    print('end\n' + options)
