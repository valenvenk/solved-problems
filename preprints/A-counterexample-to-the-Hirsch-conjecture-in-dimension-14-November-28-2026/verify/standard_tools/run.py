#!/usr/bin/env python3
"""Check the three polytopes and the two prismatoids with standard polytope software: lrs, cdd and polymake.

No Lean, and none of the other programs of verify/. From the directory that contains verify/ (or with another path
to this file):

  python3 -B verify/standard_tools/run.py        lrs for the three polytopes and polymake for the two prismatoids
                                                 (about 3 minutes; 35 checks). Needs lrs and polymake.
  python3 -B verify/standard_tools/run.py all    also cdd and polymake for the 14-dimensional and the 15-dimensional
                                                 polytope (71 checks; much longer, README.md has the times). Needs
                                                 scdd_gmp too.

A report is everything that one command writes to its standard output: graph_check.py for a polytope with lrs or
with cdd, and polymake with polytope.pl or prismatoid.pl. A report counts only if its command ended with exit code
0, and then it must be exactly the expected lines, in order, and nothing else. Each expected line is one check. The
last line of this program is "ALL 35 CHECKS PASSED" (or "ALL 71 CHECKS PASSED"), and its exit code is 0, only if no
command failed, every check passed, no check ran twice, and the reports that were checked are those of the list
REPORTS below for the mode. This is decided in this file, by Python; no helper program takes part in it.
Each call of lrs or scdd_gmp works in a new directory of its own, and its files must be there when it has ended.
Python 3.9 or later, standard library only.
"""
import os
import re
import shutil
import subprocess
import sys
import tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
CERTS = os.path.join(os.path.dirname(os.path.dirname(HERE)), 'certs')
PYTHON = [sys.executable, '-E', '-s', '-B']         # this interpreter, without PYTHON* variables and user packages
CHECKS = {'quick': 35, 'all': 71}
# The reports of each mode (tool, object), written out a second time: the tables below must produce exactly these.
QUICK = [('lrs', 'polytope14'), ('lrs', 'polytope15'), ('lrs', 'polytope14_second'),
         ('polymake', 'prismatoid19'), ('polymake', 'prismatoid20')]
REPORTS = {'quick': QUICK,
           'all': QUICK + [('cdd', 'polytope14'), ('polymake', 'polytope14'),
                           ('cdd', 'polytope15'), ('polymake', 'polytope15')]}
# name, dimension, inequalities, diameter, vertices, edges, pairs at the diameter, also cdd and polymake in mode all
POLYTOPES = [('polytope14', 14, 28, 15, 27968, 195776, 2, True),
             ('polytope15', 15, 30, 16, 49056, 367920, 1, True),
             ('polytope14_second', 14, 28, 15, 27175, 190225, 1, False)]
# name, vertices, facets, vertices of the lower and of the upper base, facets that are simplices
PRISMATOIDS = [('prismatoid19', 19, 175, '9 and 10', 173), ('prismatoid20', 20, 190, '10 and 10', 188)]


def graph_lines(tool, d, n, diameter, vertices, edges, pairs):
    """The report of graph_check.py. One line is a pattern: the numbers of pairs at the distances between 1 and the
    diameter are not fixed here; the number at distance 1 (the edges) and the number at the diameter are."""
    between = ''.join(' %d:[0-9]+' % k for k in range(2, diameter))
    return ['route: %s' % tool,
            'input: %d inequalities in dimension %d' % (n, d),
            'vertices %d, each on exactly %d inequalities and with %d neighbours; edges %d' % (vertices, d, d, edges),
            'facets %d (every inequality is tight at some vertex)' % n,
            ('pairs by distance: 1:%d%s %d:%d' % (edges, between, diameter, pairs),
             'pairs by distance: 1:%d ... %d:%d' % (edges, diameter, pairs)),
            'diameter %d, attained by %d %s; Hirsch bound %d - %d = %d'
            % (diameter, pairs, 'pair' if pairs == 1 else 'pairs', n, d, n - d),
            'PASS: the diameter exceeds the Hirsch bound']


def polytope_lines(d, n, diameter, vertices, edges):
    """The report of polytope.pl without the argument "diameter"."""
    return ['inequalities given: %d' % n, 'bounded: yes', 'dimension: %d' % d, 'facets: %d' % n,
            'vertices: %d' % vertices, 'simple: yes', 'edges: %d' % edges,
            'Hirsch bound (facets - dimension): %d' % (n - d),
            'edge steps from e_d to -e_d: %d' % diameter,
            'edge steps from e_d to the farthest vertex: %d' % diameter,
            'RESULT: two vertices need more steps than the Hirsch bound']


def prismatoid_lines(vertices, facets, sizes, simplices):
    """The report of prismatoid.pl."""
    return ['points given: %d; vertices: %d' % (vertices, vertices), 'dimension: 5', 'facets: %d' % facets,
            'bases: two facets, at heights -1 and 1, with %s vertices; every vertex is in one of them' % sizes,
            'other facets: %d, of which simplices: %d' % (facets - 2, simplices),
            'width (steps between the two bases in the dual graph): 6',
            'RESULT: the width exceeds the dimension 5']


class Checks:
    def __init__(self):
        self.passed, self.failed, self.keys = 0, 0, []

    def fail(self, message, *outputs):
        self.failed += 1
        print('FAIL: ' + message)
        for output in outputs:                      # the last lines that the command printed, indented
            for line in output.decode('ascii', 'replace').replace('\0', '?').splitlines()[-12:]:
                print('  ' + line)
        sys.stdout.flush()

    def run(self, label, argv, cwd=None, used=True):
        """Run a command to its end. Returns the lines of its standard output, or None if it failed. With used=False
        only the exit code counts (lrs and scdd_gmp: their files are read, not what they print on the screen)."""
        try:
            result = subprocess.run(argv, cwd=cwd, stdin=subprocess.DEVNULL, stdout=subprocess.PIPE,
                                    stderr=subprocess.PIPE)
        except OSError as error:
            self.fail('%s could not be started (%s)' % (label, error))
            return None
        if result.returncode != 0:
            self.fail('%s ended with exit code %d' % (label, result.returncode), result.stdout, result.stderr)
            return None
        if not used:
            return []
        try:
            text = result.stdout.decode('ascii')
        except UnicodeDecodeError:
            self.fail('%s printed bytes that are not plain text' % label)
            return None
        if any(c != '\n' and not ' ' <= c <= '~' for c in text):
            self.fail('%s printed a character that is not a printable ASCII character or a line end' % label)
            return None
        return text.split('\n')

    def compare(self, tool, name, report, expected):
        """The report must be exactly the lines of EXPECTED, in order, each ended by a line end, and nothing else.
        Each line of EXPECTED is one check. A line is a text, or a pair (pattern, short form of it)."""
        whole = report is not None and len(report) == len(expected) + 1 and report[-1] == ''
        if report is not None and not whole:
            print('NOTE: the report does not have exactly the %d expected lines' % len(expected))
        for number, line in enumerate(expected):
            self.keys.append((tool, name, number))
            if isinstance(line, tuple):
                good, line = whole and re.fullmatch(line[0], report[number]) is not None, line[1]
            else:
                good = whole and report[number] == line
            if good:
                self.passed += 1
            else:
                self.failed += 1
            print('%s: %s: %s: %s' % ('PASS' if good else 'FAIL', tool, name, line))
        sys.stdout.flush()


def show(report):
    for line in report or []:
        if line:
            print(line)
    sys.stdout.flush()


def enumerate_and_check(checks, tool, name, facets, work):
    """The report of graph_check.py for one polytope and one tool (lrs or cdd), or None if a step failed. The tool
    works in a new directory that holds only its input file, so the files that graph_check.py reads were written
    during this call of the tool."""
    lines = checks.run('to_ine.py (%s, %s)' % (tool, name), PYTHON + [os.path.join(HERE, 'to_ine.py'), facets, tool])
    if lines is None:
        return None
    try:
        place = tempfile.mkdtemp(prefix='%s_%s_' % (name, tool), dir=work)
        with open(os.path.join(place, name + '.ine'), 'w') as f:
            f.write('\n'.join(lines))
    except OSError as error:
        checks.fail('the input file for %s cannot be written (%s)' % (tool, error))
        return None
    if tool == 'lrs':
        made = [name + '.out']
        argv = ['lrs', os.path.join(place, name + '.ine'), os.path.join(place, name + '.out')]
    else:                                           # scdd_gmp writes FILE.ext, FILE.ead and FILE.ecd next to FILE.ine
        made = [name + '.ext', name + '.ead', name + '.ecd']
        argv = ['scdd_gmp', name + '.ine']
    program = '%s (%s)' % (argv[0], name)
    if checks.run(program, argv, cwd=place, used=False) is None:
        return None
    files = [os.path.join(place, file) for file in made]
    absent = [file for file, path in zip(made, files)
              if os.path.islink(path) or not os.path.isfile(path) or os.path.getsize(path) == 0]
    if absent:
        checks.fail('%s ended with exit code 0 but did not write %s' % (program, ', '.join(absent)))
        return None
    return checks.run('graph_check.py (%s, %s)' % (tool, name),
                      PYTHON + [os.path.join(HERE, 'graph_check.py'), tool, facets] + files)


def polymake(checks, name, script, path, expected):
    """Run a polymake script on one file and compare its report."""
    print('== polymake: ' + name)
    sys.stdout.flush()
    report = checks.run('%s (%s)' % (script, name), ['polymake', '--script', os.path.join(HERE, script), path])
    show(report)
    checks.compare('polymake', name, report, expected)


def main():
    mode = 'quick' if len(sys.argv) == 1 else sys.argv[1] if len(sys.argv) == 2 else None
    if mode not in CHECKS:
        print('usage: run.py [all]')
        return 2
    programs = ['lrs', 'polymake'] + (['scdd_gmp'] if mode == 'all' else [])
    missing = [program for program in programs if shutil.which(program) is None]
    for program in missing:
        print('FAIL: %s is not installed' % program)
    if missing:
        print('FAIL: a program that this mode needs is missing')
        return 1
    checks = Checks()
    with tempfile.TemporaryDirectory() as work:
        for name, d, n, diameter, vertices, edges, pairs, more in POLYTOPES:
            facets = os.path.join(CERTS, name + '_facets.txt')
            for tool in ['lrs'] + (['cdd'] if mode == 'all' and more else []):
                print('== %s: %s' % (tool, name))
                sys.stdout.flush()
                report = enumerate_and_check(checks, tool, name, facets, work)
                show(report)
                checks.compare(tool, name, report, graph_lines(tool, d, n, diameter, vertices, edges, pairs))
            if mode == 'all' and more:
                polymake(checks, name, 'polytope.pl', facets, polytope_lines(d, n, diameter, vertices, edges))
        for name, vertices, facets, sizes, simplices in PRISMATOIDS:
            polymake(checks, name, 'prismatoid.pl', os.path.join(CERTS, name + '.txt'),
                     prismatoid_lines(vertices, facets, sizes, simplices))
    total = CHECKS[mode]
    print('checks passed: %d of %d' % (checks.passed, total))
    reports = [key[:2] for key in checks.keys]
    if len(set(checks.keys)) != len(checks.keys) or sorted(set(reports)) != sorted(REPORTS[mode]):
        print('FAIL: a check ran twice, or the reports that were checked are not those of this mode')
        return 1
    if checks.failed != 0 or checks.passed != total or len(checks.keys) != total:
        print('FAIL: at least one check did not pass')
        return 1
    print('ALL %d CHECKS PASSED' % total)
    return 0


if __name__ == '__main__':
    sys.exit(main())
