"""CLI controls for the dimension-independent exact hull and width judge."""
from pathlib import Path
import subprocess
import sys
from tempfile import TemporaryDirectory
import unittest


JUDGE = Path(__file__).with_name("verify_polytope15.py")
CONTROLS = JUDGE.parent / "controls"


class PolytopeTest(unittest.TestCase):
    def check(self, path, args, code, message):
        result = subprocess.run([sys.executable, JUDGE, path, *args],
                                capture_output=True, text=True)
        self.assertEqual(result.returncode, code, result.stderr)
        self.assertEqual((result.stdout + result.stderr).strip(), message)

    def test_original_certificate(self):
        self.check(JUDGE.parent.parent / "certs/prismatoid20.txt",
                   ["--legacy", "--control-width", "6"], 0,
                   "CONTROL dimension 5, 20 vertices, 190 facets, width 6")

    def test_nonsimplicial_ridges(self):
        # Counting >= d-1 common points admits a spurious path of length 2.
        source = CONTROLS / "square_and_diamond_products.txt"
        args = ["--legacy", "--control-width", "3"]
        self.check(source, args, 1, "REJECT an input point is not a vertex")
        with TemporaryDirectory() as temp:
            only_vertices = Path(temp) / "vertices.txt"
            only_vertices.write_text("\n".join(source.read_text().splitlines()[:-2]))
            self.check(only_vertices, args, 0,
                       "CONTROL dimension 5, 32 vertices, 18 facets, width 3")

    def test_15_dimensional_simplex_prism(self):
        # Product of the 14-simplex and an interval has 15 sides and two
        # bases. Either base is adjacent to each side, hence width 2.
        with TemporaryDirectory() as temp:
            path = Path(temp) / "prism.txt"
            with path.open('w') as out:
                for h in (1, -1):
                    for i in range(15):
                        print(*(int(i == j) for j in range(14)), h, h, file=out)
            summary = "dimension 15, 30 vertices, 17 facets, width 2"
            self.check(path, ["--control-width", "2"], 0, "CONTROL " + summary)
            self.check(path, [], 1, "REJECT " + summary)

    def test_nonparallel_bases(self):
        with TemporaryDirectory() as temp:
            path = Path(temp) / "trapezoid.txt"
            path.write_text("0 0 1\n0 1 1\n1 0 -1\n2 1 -1\n")
            self.check(path, ["--control-width", "2"], 1,
                       "REJECT base hyperplanes are not parallel")


if __name__ == "__main__":
    unittest.main()
