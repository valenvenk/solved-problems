#!/usr/bin/env python3
"""Three exact counts of the paths of length five between the bases of a 5-prismatoid with simplicial lateral
facets, on 411 configurations, and the type changes of every link (Proposition "links" of the paper).

usage:  python3 search/check_links.py        (no -O: the checks are assert statements)

For each configuration the program compares the number of walks of five steps from one base to the other in
the facet graph, the path count of search/links_exact.py and its sum over the links, and it requires that every
link with a type change has an even number of at least four."""
import itertools
import random
import sys
from collections import Counter
from fractions import Fraction
from pathlib import Path

# Locate the result folder by its certificates and search programs.
ROOT = next(p for p in Path(__file__).resolve().parents if (p / "certs").is_dir() and (p / "search").is_dir())
sys.path.insert(0, str(ROOT / "search"))
import links_exact

CONFIGURATIONS = [0]


def read(path):
    return [s for s in path.read_text().splitlines() if s.strip() and not s.startswith("#")]


def mask(indices):
    return sum(1 << i for i in indices)


def check(lines, original_rows=None):
    assert all(len(s.split()) == 5 for s in lines)
    facets, labels = links_exact.facets_of(lines)
    assert set(labels) == {-1, 1}
    plus, minus = (frozenset(i for i, s in enumerate(labels) if s == sign) for sign in (1, -1))
    assert plus in facets and minus in facets
    lateral = facets - {plus, minus}
    assert all(len(f) == 5 for f in lateral)
    # Every row belongs to a simplex facet, so is a vertex.
    assert frozenset.union(*lateral) == plus | minus

    # A four-vertex intersection spans a tetrahedron in either incident
    # simplex. The two bases are disjoint. Include both of them as graph nodes.
    faces = [plus, minus, *sorted(lateral, key=mask)]
    bits = [mask(f) for f in faces]
    neighbours = [[] for _ in faces]
    for i, a in enumerate(bits):
        for j in range(i):
            if (a & bits[j]).bit_count() == 4:
                neighbours[i].append(j)
                neighbours[j].append(i)

    # dp[k][i] counts all k-step walks from i to the minus base. No test on
    # colours, on previous vertices, or on whether the distance decreases.
    walks = [[int(i == 1) for i in range(len(faces))]]
    for _ in range(5):
        walks.append([sum(walks[-1][j] for j in adj) for adj in neighbours])
    assert all(layer[0] == 0 for layer in walks[:5])
    unrestricted = walks[5][0]
    direct, changes, contributions = links_exact.analyse(lines)
    assert unrestricted == direct == sum(n for n, _ in contributions)
    assert all(c >= 4 and c % 2 == 0 for c in changes)
    CONFIGURATIONS[0] += 1
    if original_rows is not None:
        def paths(path, remaining):
            if remaining == 0:
                yield path
            else:
                for j in neighbours[path[-1]]:
                    if walks[remaining - 1][j]:
                        yield from paths(path + [j], remaining - 1)

        edge_counts, exits = Counter(), Counter()
        for path in paths([0], 5):
            assert path[-1] == 1 and len(set(path)) == 6
            common = frozenset.intersection(*(faces[i] for i in path[1:-1]))
            assert len(common & plus) == len(common & minus) == 1
            edge_counts[tuple(sorted(original_rows[i] for i in common))] += 1
            exits[tuple(sorted(original_rows[i] for i in (faces[path[1]] & plus)))] += 1
        assert sum(edge_counts.values()) == unrestricted
        for pair, paths_here in edge_counts.items():
            edge = {original_rows.index(v) for v in pair}
            changes_here = sum(
                edge <= faces[i] & faces[j] and len(faces[j] & plus) == 2
                for i in range(2, len(faces)) if edge <= faces[i] and len(faces[i] & plus) == 3
                for j in neighbours[i] if j >= 2
            )
            print("  original rows of common edge", pair, "paths", paths_here, "type changes", changes_here)
        print("  first ridge rows and path multiplicities", dict(exits))
    return unrestricted, tuple(changes)


def jitter(lines, n):
    # Independent horizontal offsets of at most 10^-9; keep the height exact.
    rng = random.Random(20261127 + n)
    out = []
    for line in lines:
        *horizontal, height = line.split()
        point = [Fraction(x) + Fraction(rng.randint(-1000, 1000), 10**12) for x in horizontal]
        out.append(" ".join([*map(str, point), height]))
    return out


def delete(lines, omitted):
    return [s for i, s in enumerate(lines, 1) if i not in omitted]


def report(label, cases):
    counts = [c for c, _ in cases]
    changes = sorted({c for _, group in cases for c in group})
    print(label, "cases", len(cases), "energy range", (min(counts), max(counts)),
          "energy sum", sum(counts), "positive changes seen", changes)


def cross_polytope():
    # The invertible map x -> (x1,x2,x3,x4,sum(x)) gives the required heights.
    lines = [" ".join(map(str, [sign * int(i == j) for j in range(4)] + [sign]))
             for sign in (1, -1) for i in range(5)]
    facets, _ = links_exact.facets_of(lines)
    assert facets == {frozenset(i + 5 * s for i, s in enumerate(signs))
                      for signs in itertools.product((0, 1), repeat=5)}
    common_edges = Counter()
    for order in itertools.permutations(range(5)):
        path = [frozenset(i + 5 if i in order[:k] else i for i in range(5))
                for k in range(6)]
        assert all(f in facets for f in path)
        assert all(len(a & b) == 4 for a, b in zip(path, path[1:]))
        edge = frozenset.intersection(*path[1:-1])
        assert edge == {5 + order[0], order[-1]}
        assert not edge <= path[0] and not edge <= path[-1]
        common_edges[edge] += 1
    assert Counter(common_edges.values()) == {6: 20}
    assert check(lines) == (120, (6,))
    print("5-cross-polytope: 120 paths, 20 common edges, both endpoints outside every path's edge star")


def main():
    if not __debug__:
        raise SystemExit("Run without -O so the checks execute.")
    cross_polytope()
    CONFIGURATIONS[0] = 0          # the cross-polytope is a control and is not counted
    for index, name in enumerate(("prismatoid20", "spark_prismatoid20_flex28-a")):
        lines = read(ROOT / "certs" / (name + ".txt"))
        cases = [check(lines)]
        special = ({1, 8, 19, 20}, {8, 20})[index]
        for row in range(1, 21):
            original_rows = [i for i in range(1, 21) if i != row] if row in special else None
            if original_rows is not None:
                print(name, "deleted", row)
            cases.append(check(delete(lines, {row}), original_rows))
        report(name + " original and single deletions", cases)

        rng = random.Random(20261127 + index)
        omissions = set()
        while len(omissions) < 120:
            omissions.add(tuple(sorted(rng.sample(range(1, 21), rng.randint(2, 5)))))
        cases = [check(delete(lines, rows)) for rows in sorted(omissions)]
        report(name + " random multiple deletions", cases)
        print("  omitted row counts", sorted(Counter(map(len, omissions)).items()))

    for n in (24, 25, 28, 48):
        lines = read(ROOT / "sources" / f"prismatoid{n}.txt")
        perturbed = jitter(lines, n)
        cases, perturbed_rows = [], []
        for row in range(n + 1):
            original = delete(lines, {row})  # row 0 retains the whole parent
            facets, labels = links_exact.facets_of(original)
            sizes = Counter(len(f) for f in facets if len({labels[i] for i in f}) == 2)
            if not row:
                print(n, "original lateral facet sizes", sorted(sizes.items()))
            if set(sizes) == {5}:
                result = check(original)
            else:
                perturbed_rows.append(row)
                result = check(delete(perturbed, {row}))
            if row:
                cases.append(result)
            else:
                print(n, "parent", result)
        print(n, "cases requiring perturbation (0 = parent)", perturbed_rows)
        report(str(n) + " single deletions", cases)
    print("the three counts agree in all %d configurations; every link has zero or an even number of at least "
          "four type changes" % CONFIGURATIONS[0])


if __name__ == "__main__":
    main()
