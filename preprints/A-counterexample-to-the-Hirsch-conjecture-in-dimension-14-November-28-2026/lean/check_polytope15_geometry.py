#!/usr/bin/env python3
"""Compare the Lean matrix and positive weights with the polar certificate.

The right-hand side of each inequality is implicitly 1 in Lean.
"""
import argparse
import json
import re
import sys
from pathlib import Path

directory = Path(__file__).resolve().parent
parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("--dimension", choices=(14, 15), default=15, type=int)
dimension = parser.parse_args().dimension
row_count = 2 * dimension
certificate = directory.parent / f"certs/polytope{dimension}_facets.txt"
cert_rows, cert_weights = [], []
for line in certificate.read_text().splitlines():
    if line.startswith("# weights "):
        if cert_weights:
            sys.exit("FAIL: duplicate certificate weight list")
        cert_weights = [int(v) for v in line.split()[2:]]
    fields = line.partition("#")[0].split()
    if fields:
        *a, rhs = map(int, fields)
        if rhs != 1 or len(a) != dimension:
            sys.exit(f"FAIL: expected {dimension} coefficients and right-hand side 1")
        cert_rows.append(a)
if len(cert_rows) != row_count or len(cert_weights) != row_count:
    sys.exit(f"FAIL: expected {row_count} rows and {row_count} weights")


def literal(source, name, pattern):
    declaration = re.search(rf"^(?:private )?def {name}\b[^:=]*:[^=]*:=\s*", source, re.M)
    if declaration is None:
        sys.exit(f"FAIL: missing Lean definition of {name}")
    match = re.match(pattern, source[declaration.end():])
    if match is None:
        sys.exit(f"FAIL: expected an integer array or list literal for {name}")
    rest = source[declaration.end() + match.end():].lstrip()
    if not rest.startswith(("def ", "private def ", "/--")):
        sys.exit(f"FAIL: extra expression after the {name} literal")
    return json.loads(match[0].replace("#[", "["))


for filename in [f"Polytope{dimension}Geometry.lean"]:
    source = (directory / filename).read_text()
    lean_rows = literal(source, "rows", r"#\[(?:\s*#\[[\d,\s-]+\],?)+\s*\](?=\s*\n)")
    lean_weights = literal(source, "weights", r"#?\[[\d,\s-]+\](?=\s*\n)")
    if lean_rows != cert_rows or lean_weights != cert_weights:
        sys.exit(f"FAIL: {filename} differs from the certificate")
    print(f"OK: {filename} matches all {row_count} rows and {row_count} weights")
