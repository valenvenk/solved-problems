#!/usr/bin/env python3
"""Check that the points in Prismatoid20.lean are certs/prismatoid20.txt.

Run from problems/hirsch-prismatoid:  python3 lean/check_pts.py
Exit 0 only if the Lean list `pts` has the same 20 rows, in the same order,
as the certificate with x1..x4 multiplied by 10^4 exactly and the height kept.
Standard library only. Written by Claude in the Spark session, 2026-11-26.
"""
import re
import sys
from fractions import Fraction

cert = [line.split() for line in open("certs/prismatoid20.txt")
        if line.split("#", 1)[0].strip()]
src = open("lean/Prismatoid20.lean").read()
block = src[src.index("def pts"):src.index("def hpts")]
lean_rows = [[int(v) for v in row.split(",")]
             for row in re.findall(r"\[(-?\d+(?:,\s*-?\d+){4})\]", block)]

expected = []
for row in cert:
    xs = [Fraction(v) * 10**4 for v in row[:4]]
    if any(x.denominator != 1 for x in xs):
        sys.exit("FAIL: a coordinate has more than 4 decimals")
    expected.append([int(x) for x in xs] + [int(row[4])])

ok = len(cert) == 20 and lean_rows == expected
print(("OK" if ok else "FAIL") + ": %d rows in the Lean file, %d in the certificate, identical: %s"
      % (len(lean_rows), len(cert), lean_rows == expected))
sys.exit(0 if ok else 1)
