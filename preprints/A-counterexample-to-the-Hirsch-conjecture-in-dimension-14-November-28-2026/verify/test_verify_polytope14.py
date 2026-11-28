"""CLI controls for the exact dimension-14 primal and polar judges."""
from pathlib import Path
import subprocess
import sys
from tempfile import TemporaryDirectory
import unittest


JUDGE = Path(__file__).with_name("verify_polytope15.py")
POLAR = JUDGE.with_name("check_polar15.py")
CERTS = JUDGE.parent.parent / "certs"


def data(path):
    return [list(map(int, fields)) for line in path.read_text().splitlines()
            if (fields := line.partition("#")[0].split())]


class Polytope14Test(unittest.TestCase):
    def check(self, path, args, code, message, judge=JUDGE):
        result = subprocess.run([sys.executable, judge, path, *args],
                                capture_output=True, text=True)
        self.assertEqual(result.returncode, code, result.stderr)
        self.assertEqual((result.stdout + result.stderr).strip(), message)

    def test_14_dimensional_witness(self):
        path = CERTS / "polytope14.txt"
        self.check(path, ["--dimension", "14"], 0,
                   "ACCEPT dimension 14, 28 vertices, 27968 facets, width 15")
        self.check(path, [], 1, "REJECT target requires dimension 15 and 30 vertices")

    def test_14_dimensional_short_width(self):
        with TemporaryDirectory() as temp:
            path = Path(temp) / "prism.txt"
            with path.open('w') as out:
                for h in (1, -1):
                    for i in range(14):
                        print(*(int(i == j) for j in range(13)), h, h, file=out)
            self.check(path, ["--dimension", "14"], 1,
                       "REJECT dimension 14, 28 vertices, 16 facets, width 2")

    def test_14_dimensional_polar_weights(self):
        polar = CERTS / "polytope14_facets.txt"
        self.check(polar, [], 1, "REJECT positive weights", POLAR)
        with TemporaryDirectory() as temp:
            path = Path(temp) / "polar.txt"
            lines = polar.read_text().splitlines()
            for i, line in enumerate(lines):
                if line.startswith("# weights "):
                    weights = list(map(int, line.split()[2:]))
                    weights[0] += 1
                    lines[i] = "# weights " + " ".join(map(str, weights))
            path.write_text("\n".join(lines))
            self.check(path, ["--dimension", "14"], 1,
                       "REJECT invalid interior certificate", POLAR)

    def test_14_dimensional_polar_certificate(self):
        vertices = CERTS / "polytope14.txt"
        polar = CERTS / "polytope14_facets.txt"
        self.assertEqual(data(polar), [v[:-1] + [1] for v in data(vertices)])
        result = subprocess.run([sys.executable, POLAR, polar, "--dimension", "14"],
                                capture_output=True, text=True)
        self.assertEqual(result.returncode, 0, result.stderr)
        self.assertEqual(result.stdout.splitlines()[0], "POLAR 27968 vertices, distance 15")

    def test_14_dimensional_polar_distance_threshold(self):
        # An invertible linear image of the cube. The two designated
        # vertices are opposite and their distance is exactly 14.
        with TemporaryDirectory() as temp:
            path = Path(temp) / "cube.txt"
            with path.open('w') as out:
                print("# weights", *([1] * 28), file=out)
                for h in (1, -1):
                    for i in range(14):
                        print(*(h * int(i == j) for j in range(13)), h, 1, file=out)
            self.check(path, ["--dimension", "14"], 1, "REJECT distance below 15", POLAR)


if __name__ == "__main__":
    unittest.main()
