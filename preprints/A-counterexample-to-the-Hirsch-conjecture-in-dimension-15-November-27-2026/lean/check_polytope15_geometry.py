#!/usr/bin/env python3
"""Compare both Lean matrices and weight lists with the integer certificate.

The certificate has 30 rows of 15 coefficients followed by the right-hand
side 1. Each Lean source uses an implicit right-hand side of 1. The original
Lean file also supplies a walk, checked by its own Lean theorems.
"""
import json
import re
import sys
from pathlib import Path

directory = Path(__file__).resolve().parent
certificate = directory.parent / "certs/codex_polytope15_facets.txt"
cert_rows, cert_weights = [], []
for line in certificate.read_text().splitlines():
    if line.startswith("# weights "):
        if cert_weights:
            sys.exit("FAIL: duplicate certificate weight list")
        cert_weights = [int(v) for v in line.split()[2:]]
    fields = line.partition("#")[0].split()
    if fields:
        *a, rhs = map(int, fields)
        if rhs != 1 or len(a) != 15:
            sys.exit("FAIL: expected 15 coefficients and right-hand side 1")
        cert_rows.append(a)
if len(cert_rows) != 30 or len(cert_weights) != 30:
    sys.exit("FAIL: expected 30 rows and 30 weights")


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


for filename in ("Polytope15.lean", "Polytope15Geometry.lean"):
    source = (directory / filename).read_text()
    lean_rows = literal(source, "rows", r"#\[(?:\s*#\[[\d,\s-]+\],?)+\s*\](?=\s*\n)")
    lean_weights = literal(source, "weights", r"#?\[[\d,\s-]+\](?=\s*\n)")
    if lean_rows != cert_rows or lean_weights != cert_weights:
        sys.exit(f"FAIL: {filename} differs from the certificate")
    print(f"OK: {filename} matches all 30 rows and 30 weights")
