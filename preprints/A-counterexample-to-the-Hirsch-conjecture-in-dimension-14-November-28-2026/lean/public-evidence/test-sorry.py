"""Check that a compiled theorem containing sorry is rejected by the public audit."""

import os
from pathlib import Path
import shutil
import subprocess
import tempfile


PUBLIC = Path(__file__).resolve().parents[1]


def run_lean(directory, env, args, expected_exit):
    proc = subprocess.run(["lean", "-j1", *args], cwd=directory, env=env, text=True,
                          stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
    if proc.returncode != expected_exit:
        raise SystemExit(f"Unexpected Lean exit {proc.returncode}:\n{proc.stdout}")
    return proc.stdout


def main():
    with tempfile.TemporaryDirectory() as temporary:
        work = Path(temporary)
        shutil.copyfile(PUBLIC / "PublicAudit.lean", work / "PublicAudit.lean")
        shutil.copyfile(PUBLIC / "polytope-proofs/lean-toolchain", work / "lean-toolchain")
        env = dict(os.environ, LEAN_PATH=str(work))
        for key in ("ELAN_TOOLCHAIN", "LEAN_SYSROOT"):
            env.pop(key, None)

        modules = {}
        for dimension in (14, 15):
            names = [f"Hirsch{dimension}.{name}" for name in ("paper_polytope", "paper_diameter")]
            names.extend(f"Polytope{dimension}Geometry.{name}" for name in
                         ("geometry_facts", "irredundant", "codimension_one_faces"))
            modules[f"FullDiameter{dimension}"] = names
        for vertices in (19, 20):
            modules[f"Count{vertices}"] = [f"HirschPrism.Example{vertices}.{name}" for name in
                                           ("extreme_points", "real_facet_count", "geometric_width_six")]

        (work / "PUBLIC-SET.txt").write_text("".join(f"polytope-proofs/{m}.lean\n" for m in modules))
        for module, names in modules.items():
            source = "".join(f"theorem {name} : True := True.intro\n" for name in names)
            (work / f"{module}.lean").write_text(source)
            run_lean(work, env, ["-o", f"{module}.olean", f"{module}.lean"], 0)

        audit_args = ["-DwarningAsError=true", "./PublicAudit.lean"]
        good = run_lean(work, env, audit_args, 0)
        if good.strip() != "PASS: 16 required results; 16 local theorems, three allowed axioms":
            raise SystemExit(f"Unexpected positive control:\n{good}")

        # This extra local theorem is outside the list of 16 required results.
        with (work / "Count20.lean").open("a") as stream:
            stream.write("theorem placeholderControl : False := by sorry\n")
        warning = run_lean(work, env, ["-o", "Count20.olean", "Count20.lean"], 0)
        if "Count20.lean:4:" not in warning or "declaration uses `sorry`" not in warning:
            raise SystemExit(f"Missing placeholder warning:\n{warning}")
        rejection = run_lean(work, env, audit_args, 1)
        if "placeholderControl depends on sorryAx" not in rejection or "PASS:" in rejection:
            raise SystemExit(f"Unexpected audit diagnostic:\n{rejection}")
        print(warning.strip())
        print(rejection.strip())
        print("PASS: the proof module compiled and PublicAudit rejected its sorryAx dependency")


if __name__ == "__main__":
    main()
