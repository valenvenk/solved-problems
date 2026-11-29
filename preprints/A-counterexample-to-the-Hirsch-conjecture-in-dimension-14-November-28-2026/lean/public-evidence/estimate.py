"""Estimate elapsed time and worker memory from partial measurements, without building proofs."""
import csv
import heapq
import statistics
from pathlib import Path


EVIDENCE = Path(__file__).resolve().parent
PROOFS = EVIDENCE.parent / "polytope-proofs"
WORKERS = 18
UNTIMED_RSS_KIB = 3_000_000


def read_rows(name):
    with (EVIDENCE / name).open() as stream:
        return list(csv.DictReader(stream, delimiter="\t"))


def read_observations():
    observations = {"build": {}, "replay": {}}
    for row in read_rows("measurements.tsv"):
        members = row["module"].split("+")
        cpu = row["user_plus_system_seconds"]
        # The only multi-module measurement timed a group of seven as one process.
        for module in members:
            observations[row["phase"]][module] = {
                "wall_s": float(row["wall_seconds"]) / len(members),
                "cpu_s": None if cpu == "-" else float(cpu) / len(members),
                "rss_kib": int(row["peak_rss_KiB"]),
            }
    return observations


def duration(observation, metric):
    value = observation[metric]
    return observation["wall_s"] if value is None else value


def phase_durations(modules, sources, observations, metric):
    durations = {}
    for phase, other in (("build", "replay"), ("replay", "build")):
        measured = observations[phase]
        typical_small = statistics.median(
            duration(record, metric) for module, record in measured.items()
            if sources[module].stat().st_size < 15_000
        )
        for module in modules:
            record = measured.get(module) or observations[other].get(module)
            durations[phase, module] = duration(record, metric) if record else typical_small
    return durations


def schedule(modules, dependencies, durations, memory):
    remaining = set(modules)
    completed = set()
    ready = []
    running = []
    elapsed = 0.0
    peak = 0
    while remaining or running or ready:
        eligible = sorted((m for m in remaining if dependencies[m] <= completed), reverse=True)
        ready.extend(eligible)
        remaining.difference_update(eligible)
        while ready and len(running) < WORKERS:
            module = ready.pop()
            finish = elapsed + durations["build", module] + durations["replay", module]
            heapq.heappush(running, (finish, module))
        if not running:
            raise ValueError("Cyclic or unresolved module imports")
        peak = max(peak, sum(memory[module] for _, module in running))
        elapsed = running[0][0]
        while running and running[0][0] == elapsed:
            _, module = heapq.heappop(running)
            completed.add(module)
    return elapsed / 60, peak / 2**20


def main():
    modules = {row["module"] for row in read_rows("modules.tsv")}
    sources = {m: PROOFS.joinpath(*m.split(".")).with_suffix(".lean") for m in modules}
    dependencies = {}
    for module, source in sources.items():
        imported = {n for line in source.read_text().splitlines()
                    if line.startswith("import ") for n in line[7:].split()}
        dependencies[module] = imported & modules
    observations = read_observations()
    memory = {
        m: max((phase[m]["rss_kib"] for phase in observations.values() if m in phase),
               default=UNTIMED_RSS_KIB)
        for m in modules
    }
    for metric in ("cpu_s", "wall_s"):
        durations = phase_durations(modules, sources, observations, metric)
        minutes, rss = schedule(modules, dependencies, durations, memory)
        print(f"{metric} estimate: {minutes:.1f} minutes, {rss:.2f} GiB summed worker RSS, "
              f"{sum(durations.values()) / 3600:.2f} summed worker-hours")
    largest = sum(sorted(memory.values(), reverse=True)[:WORKERS]) / 2**20
    print(f"Sum of the {WORKERS} largest recorded or imputed process maxima: {largest:.2f} GiB")


if __name__ == "__main__":
    main()
