"""Reading a certificate strictly.

A coordinate must be a JSON string ("-27936963/500000000", "0.25", "3") or a JSON integer. A bare JSON decimal is
refused: it would pass through a binary floating-point number before it becomes a fraction, and an exact
coplanarity can be rounded away (example: 9007199254740993.0). Every point must have exactly DIM
coordinates. Standard library only.
"""
import json
from fractions import Fraction
from pathlib import Path

DIM = 5


class CertError(Exception):
    pass


def labels(data, key, n):
    v = data.get(key)
    if (not isinstance(v, list) or len(v) != DIM or any(type(i) is not int for i in v) or len(set(v)) != DIM
            or any(not 0 <= i < n for i in v)):
        raise CertError(f'"{key}" must be a list of {DIM} distinct labels between 0 and {n - 1}')
    return v


def load(path):
    """(points as lists of Fractions, start labels, target labels); raises CertError on any malformed input."""
    def no_duplicates(pairs):
        keys = [k for k, _ in pairs]
        if len(set(keys)) != len(keys):
            raise CertError('a key occurs twice in the certificate')     # otherwise the last one silently wins
        return dict(pairs)
    try:
        data = json.loads(Path(path).read_text(), object_pairs_hook=no_duplicates)
    except (OSError, ValueError) as e:
        raise CertError(f'cannot read the certificate: {e}')
    if not isinstance(data, dict) or not isinstance(data.get('points'), list) or len(data['points']) < DIM + 1:
        raise CertError('"points" must be a list of at least six points')
    pts = []
    for k, row in enumerate(data['points']):
        if not isinstance(row, list) or len(row) != DIM:
            raise CertError(f'point {k} does not have exactly {DIM} coordinates')
        out = []
        for x in row:
            if type(x) is int:
                out.append(Fraction(x))
            elif type(x) is str:
                try:
                    out.append(Fraction(x))
                except (ValueError, ZeroDivisionError):
                    raise CertError(f'point {k}: "{x}" is not a rational number')
            else:
                raise CertError(f'point {k}: a coordinate is neither a string nor an integer (a decimal must be '
                                f'written as a string)')
        pts.append(out)
    n = len(pts)
    if len({tuple(p) for p in pts}) != n:
        raise CertError('two points are equal')
    return pts, labels(data, 'start', n), labels(data, 'target', n)


def simplicial_hull(pts):
    """The facets of the hull as bit masks and the ridge adjacency, or raises CertError.

    Checked in exact arithmetic: no supporting plane holds a sixth point, every point is a vertex, every ridge
    lies in exactly two facets, the dual graph is connected."""
    import rlib
    n = len(pts)
    facets, nons = rlib.brute_hull(pts)
    if nons:
        raise CertError('a supporting plane holds more than five points')
    if not facets:
        raise CertError('the points span no 5-dimensional hull')
    used = 0
    for f in facets:
        used |= f
    if used != (1 << n) - 1:
        raise CertError('a point is not a vertex of the hull')
    adj, ridges, bad = rlib.adjacency(facets)
    if bad or any(len(v) != DIM for v in adj.values()):
        raise CertError('a ridge is not in exactly two facets')
    seen = {facets[0]}
    stack = [facets[0]]
    while stack:
        for g in adj[stack.pop()]:
            if g not in seen:
                seen.add(g)
                stack.append(g)
    if len(seen) != len(facets):
        raise CertError('the dual graph is not connected')
    return facets, adj, ridges
