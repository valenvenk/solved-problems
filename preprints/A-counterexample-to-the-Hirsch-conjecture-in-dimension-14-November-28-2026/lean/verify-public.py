#!/usr/bin/env python3
"""Check the two inequality polytopes and the two starting prismatoids (Python 3.9+)."""
import argparse
import concurrent.futures
import graphlib
import hashlib
import json
import os
from pathlib import Path
import re
import subprocess
import sys
import tempfile

ROOT = Path(__file__).resolve().parent
PROOFS = ROOT / "polytope-proofs"
SUPPORT = {"PUBLIC-SET.txt", "PUBLIC-SHA256SUMS", "PublicAudit.lean", "verify-public.py",
           "polytope-proofs/lean-toolchain", "polytope-proofs/lake-manifest.json",
           "polytope-proofs/lakefile.toml"}
IMPORT = re.compile(r"^import ([A-Za-z0-9_.]+)$", re.MULTILINE)
BINARY = re.compile(r'(?:word_file|profile_store|read_chunk)%[ \t]+"([\w./]+\.bin)"')
LIBRARIES = {"Init", "Lean", "Mathlib"}


def check_files():
    header, *files = (ROOT / "PUBLIC-SET.txt").read_text().splitlines()
    declared = re.fullmatch(r"# ([0-9]+) files, ([0-9]+) bytes including this list and its checksums", header)
    if not declared or int(declared[1]) != len(files):
        raise ValueError("Incorrect public file count or manifest header")
    if files != sorted(set(files)):
        raise ValueError("PUBLIC-SET.txt must contain sorted, unique paths")
    checks = {}
    for line in (ROOT / "PUBLIC-SHA256SUMS").read_text().splitlines():
        digest, name = line.split("  ")
        if name in checks or not re.fullmatch("[0-9a-f]{64}", digest):
            raise ValueError(f"Invalid or duplicate checksum for {name}")
        checks[name] = digest
    if set(checks) != set(files) - {"PUBLIC-SHA256SUMS"}:
        raise ValueError("Checksum file and public file list disagree")
    for name, digest in checks.items():
        path = Path(name)
        if path.is_absolute() or ".." in path.parts:
            raise ValueError(f"Expected a relative package path: {name}")
        with (ROOT / path).open("rb") as stream:
            measured = hashlib.sha256()
            for block in iter(lambda: stream.read(1024 * 1024), b""):
                measured.update(block)
        if measured.hexdigest() != digest:
            raise ValueError(f"SHA-256 mismatch: {name}")

    if sum((ROOT / name).stat().st_size for name in files) != int(declared[2]):
        raise ValueError("Incorrect public byte count")

    # The selected sources use one import per line and three binary-literal readers.
    deps = {}
    used = set(SUPPORT)

    def visit(mod):
        if mod in deps or mod.split(".")[0] in LIBRARIES:
            return
        source = PROOFS.joinpath(*mod.split(".")).with_suffix(".lean")
        text = source.read_text()
        used.add(source.relative_to(ROOT).as_posix())
        local = {m for m in IMPORT.findall(text) if m.split(".")[0] not in LIBRARIES}
        deps[mod] = local
        used.update("polytope-proofs/" + name for name in BINARY.findall(text))
        for m in local:
            visit(m)

    for root in IMPORT.findall((ROOT / "PublicAudit.lean").read_text()):
        visit(root)
    if used != set(files):
        difference = sorted(used.symmetric_difference(files))
        raise ValueError(f"File list differs from the module and data dependencies: {difference}")
    return deps


def run(args, cwd, env):
    process = subprocess.run(args, cwd=cwd, env=env, text=True,
                             stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
    if process.returncode:
        raise RuntimeError(f"{args[0]} failed ({process.returncode}):\n{process.stdout}")
    return process.stdout.strip()


def environment(project, output):
    for name in ("lean-toolchain", "lake-manifest.json"):
        if (project / name).read_bytes() != (PROOFS / name).read_bytes():
            raise ValueError(f"Dependency project has a different {name}")
    env = dict(os.environ, LEAN_NUM_THREADS="1")
    for key in ("LEAN_PATH", "LEAN_SYSROOT", "ELAN_TOOLCHAIN"):
        env.pop(key, None)
    packages = (project / ".lake" / "packages").resolve()
    if not (packages / "mathlib/.lake/build/lib/lean/Mathlib.olean").is_file():
        print("Preparing the pinned Mathlib cache", file=sys.stderr, flush=True)
        subprocess.run(["lake", "exe", "cache", "get"], cwd=project, env=env, check=True)
    locked = json.loads((PROOFS / "lake-manifest.json").read_text())["packages"]
    libraries = {(packages / p["name"] / ".lake/build/lib/lean").resolve() for p in locked}
    for package in locked:
        checkout = packages / package["name"]
        if (checkout / ".git").exists():
            if run(["git", "rev-parse", "HEAD"], checkout, env) != package["rev"]:
                raise ValueError(f"Wrong revision of {package['name']}")
            if run(["git", "status", "--porcelain", "--untracked-files=no"], checkout, env):
                raise ValueError(f"Tracked files differ in {package['name']}")
    prefix = Path(run(["lake", "env", "lean", "--print-prefix"], project, env))
    env["PATH"] = str(prefix / "bin") + os.pathsep + env["PATH"]
    version = (PROOFS / "lean-toolchain").read_text().strip().split(":v")[-1]
    if run(["lean", "--short-version"], project, env) != version:
        raise ValueError(f"Expected Lean {version}")
    if run(["lean", "--githash"], project, env) != "611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9":
        raise ValueError("Lean compiler revision differs")
    # Only pinned package libraries and the fresh local output enter LEAN_PATH.
    dependency_paths = run(["lake", "env", sys.executable, "-c",
                            "import os; print(os.environ['LEAN_PATH'])"], project, env)
    paths = [(project / p).resolve() for p in dependency_paths.split(os.pathsep) if p]
    env["LEAN_PATH"] = os.pathsep.join([str(output), *(str(p) for p in paths if p in libraries)])
    return env


def memory_limit():
    # Six GiB per worker plus two GiB reserved. A reader may always select fewer.
    try:
        available = os.sysconf("SC_AVPHYS_PAGES") * os.sysconf("SC_PAGE_SIZE")
        proc = Path("/proc/meminfo")
        if proc.is_file():
            match = re.search(r"^MemAvailable:\s+(\d+) kB$", proc.read_text(), re.MULTILINE)
            if match:
                available = int(match.group(1)) * 1024
        limit = Path("/sys/fs/cgroup/memory.max")
        usage = limit.with_name("memory.current")
        if limit.is_file() and usage.is_file():
            maximum = limit.read_text().strip()
            if maximum.isdigit():
                available = min(available, int(maximum) - int(usage.read_text()))
        return max(1, (available - (2 << 30)) // (6 << 30))
    except (AttributeError, OSError, ValueError):
        return 1


def verify(deps, project, workers):
    # Every invocation starts with an empty local object directory.
    with tempfile.TemporaryDirectory(prefix="hirsch-proof-", dir=ROOT) as directory:
        out = Path(directory)
        env = environment(project, out)

        def replay(mod):
            output = run(["leanchecker", "-v", mod], out, env)
            if output != f"replaying {mod}":
                raise ValueError(f"Expected kernel replay for {mod}, got {output}")

        def check_module(mod):
            source = Path(*mod.split(".")).with_suffix(".lean")
            target = (out / source).with_suffix(".olean")
            target.parent.mkdir(exist_ok=True, parents=True)
            diagnostics = run(["lean", "-j1", "-o", str(target), str(source)], PROOFS, env)
            if "warning:" in diagnostics:
                print(diagnostics, file=sys.stderr, flush=True)
            replay(mod)

        order = graphlib.TopologicalSorter(deps)
        order.prepare()
        print(f"Compiling and replaying {len(deps)} proof modules with up to {workers} worker(s)",
              file=sys.stderr, flush=True)
        with concurrent.futures.ThreadPoolExecutor(max_workers=workers) as pool:
            pending = {}
            ready = []
            checked = 0
            while order.is_active():
                ready.extend(sorted(order.get_ready(), reverse=True))
                limit = min(workers, memory_limit())
                while ready and len(pending) < limit:
                    name = ready.pop()
                    pending[pool.submit(check_module, name)] = name
                done, _ = concurrent.futures.wait(pending,
                           return_when=concurrent.futures.FIRST_COMPLETED)
                for future in done:
                    module = pending.pop(future)
                    future.result()
                    order.done(module)
                    checked += 1
                    print(f"[{checked}/{len(deps)}] {module}", file=sys.stderr, flush=True)

        audit = run(["lean", "-j1", "-DwarningAsError=true", "-o", str(out / "PublicAudit.olean"),
                     str(ROOT / "PublicAudit.lean")], ROOT, env)
        if not re.fullmatch(r"PASS: 16 required results; [1-9][0-9]* local theorems, three allowed axioms", audit):
            raise ValueError(f"Unexpected audit output: {audit}")
        replay("PublicAudit")
        print(audit)
        print(f"PASS: {len(deps)} proof modules compiled and replayed")


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--check-files", action="store_true", help="check file hashes and dependency coverage")
    p.add_argument("--project", type=Path, default=PROOFS, help="use an existing pinned Lake project")
    p.add_argument("--workers", type=int, default=18, help="upper limit on concurrent Lean processes")
    args = p.parse_args()
    if args.workers < 1:
        p.error("--workers must be positive")
    deps = check_files()
    if args.check_files:
        print(f"PASS: public file hashes and dependency coverage ({len(deps)} proof modules)")
    else:
        cpus = len(os.sched_getaffinity(0)) if hasattr(os, "sched_getaffinity") else os.cpu_count()
        # Leave two available logical CPUs on multiprocessor machines.
        workers = min(18, args.workers, max(1, (cpus or 1) - 2))
        verify(deps, args.project.resolve(), workers)


if __name__ == "__main__":
    try:
        main()
    except (OSError, ValueError, RuntimeError, subprocess.CalledProcessError) as error:
        sys.exit(str(error))
