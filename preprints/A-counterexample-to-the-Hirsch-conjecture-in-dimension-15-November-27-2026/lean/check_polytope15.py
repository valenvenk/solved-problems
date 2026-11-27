#!/usr/bin/env python3
"""Check that the data in Polytope15.lean are certs/codex_polytope15_facets.txt.

Run from problems/hirsch-prismatoid:  python3 lean/check_polytope15.py
Exit 0 only if the Lean array `rows` has the same 30 rows, in the same order,
as the certificate (each row a_1 .. a_15 with right-hand side 1), and the Lean
list `weights` is the line `# weights` of the certificate.
The walk (`exchanges`) is not compared: the Lean file checks it with the plain
definitions. Standard library only. Written by Claude in the Spark session,
2026-11-26.
"""
import re
import sys

cert_rows, cert_weights = [], []
for line in open("certs/codex_polytope15_facets.txt"):
    if line.startswith("# weights "):
        cert_weights = [int(v) for v in line.split()[2:]]
    fields = line.partition("#")[0].split()
    if fields:
        *a, rhs = (int(v) for v in fields)
        if rhs != 1 or len(a) != 15:
            sys.exit("FAIL: a certificate row is not 15 numbers and the right-hand side 1")
        cert_rows.append(a)

src = open("lean/Polytope15.lean").read()
block = src[src.index("def rows"):src.index("def row (i")]
lean_rows = [[int(v) for v in r.split(",")] for r in re.findall(r"#\[(-?\d+(?:,\s*-?\d+){14})\]", block)]
wblock = src[src.index("def weights"):]
wblock = wblock[wblock.index("[") + 1:wblock.index("]")]
lean_weights = [int(v) for v in wblock.split(",")]

ok_rows = len(cert_rows) == 30 and lean_rows == cert_rows
ok_weights = len(cert_weights) == 30 and lean_weights == cert_weights
print(("OK" if ok_rows and ok_weights else "FAIL")
      + ": rows %d in Lean, %d in the certificate, identical: %s; weights identical: %s"
      % (len(lean_rows), len(cert_rows), lean_rows == cert_rows, lean_weights == cert_weights))
sys.exit(0 if ok_rows and ok_weights else 1)
