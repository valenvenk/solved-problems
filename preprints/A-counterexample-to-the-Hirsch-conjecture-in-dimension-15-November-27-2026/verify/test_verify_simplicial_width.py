"""Controls for verify_simplicial_width.py with answers known by hand (Claude)."""
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path

JUDGE = Path(__file__).resolve().parent / "verify_simplicial_width.py"

SQUARE = "0 1 1\n1 1 1\n0 -1 -1\n1 -1 -1\n"                       # width 2
DIAGONAL = "0 0 1\n3 1 1\n1 0 -1\n2 5 -1\n"                        # the + pair is a diagonal, not an edge
OCTAHEDRON = "2 0 1 1\n-1 2 1 1\n-1 -2 1 1\n-2 0 -1 -1\n1 2 -1 -1\n1 -2 -1 -1\n"   # antiprism: width 3
PRISM = "2 0 1 1\n-1 2 1 1\n-1 -2 1 1\n2 0 -1 -1\n-1 2 -1 -1\n-1 -2 -1 -1\n"      # side facets are squares
NOT_PARALLEL = "0 0 1\n3 0 1\n0 2 -1\n2 3 -1\n"                  # Codex: both classes are edges, but not parallel
LONG_ROW = "0 0 1\n4 0 1\n0 4 -1\n4 4 1 73 -1\n"                # Codex: a row with too many fields
INTERIOR = "2 0 1 1\n-1 2 1 1\n-1 -2 1 1\n0 0 0 -1\n1 2 -1 -1\n1 -2 -1 -1\n"      # the - class is not a facet


def run(text, width):
    with tempfile.NamedTemporaryFile("w", suffix=".txt", delete=False) as f:
        f.write(text)
    result = subprocess.run([sys.executable, "-B", str(JUDGE), f.name, str(width)], capture_output=True, text=True)
    Path(f.name).unlink()
    return result.returncode, result.stdout.strip()


class Controls(unittest.TestCase):
    def test_square(self):
        self.assertEqual(run(SQUARE, 2), (0, "ACCEPT dimension 2, 4 vertices, 4 facets (all simplices), 4 ridges, width 2"))
        self.assertEqual(run(SQUARE, 3)[0], 1)

    def test_octahedron(self):
        self.assertEqual(run(OCTAHEDRON, 3), (0, "ACCEPT dimension 3, 6 vertices, 8 facets (all simplices), 12 ridges, width 3"))
        self.assertEqual(run(OCTAHEDRON, 4)[0], 1)

    def test_rejects(self):
        for text in (DIAGONAL, PRISM, INTERIOR, NOT_PARALLEL, LONG_ROW, "", "0 0 1\n4 -1\n"):
            code, out = run(text, 1)
            self.assertEqual(code, 1, out)
            self.assertTrue(out.startswith("REJECT"), out)


if __name__ == "__main__":
    unittest.main()
