"""Run the indicated proof packages against local pinned dependencies."""
import concurrent.futures
import csv
import os
import subprocess
import sys
import time
from pathlib import Path

here = Path(__file__).resolve().parent
workspace = here.parent
v6 = workspace.parent / "obelisk-v6"
jobs = {}


def bash(path, *args):
    script = workspace / path
    jobs[path] = (script.parent, ["bash", script.name, *map(str, args)])


for package in """
minimum-recovery/occurrence minimum-recovery/visibility minimum-recovery/presence
minimum-recovery/origin minimum-recovery/identity minimum-recovery/recursive-otherness
minimum-recovery/critical-cover minimum-recovery/asymptotic minimum-recovery/calculus
minimum-recovery/reciprocity minimum-recovery/four-probes minimum-recovery/realization
minimum-recovery/relation minimum-recovery/perp minimum-recovery
forcing forcing/axiom forcing/execution forcing/composition forcing/recursive-probe
otherness charge-identity charge-persistence charge-separation charge-recovery
beta-relations local-boundary change-question composition-cost
gravity-cells gravity-complexity gravity-fusion gravity-identity gravity-five-circles
invariant-of-replay neutral-records pair-memory
return-from-otherness shared-probe one-law persistence-from-otherness
""".split():
    bash(package + "/check.sh")
for package in ("Otherness-Propagation", "Otherness-Dynamics", "Otherness-Invariant",
                "witness-frontier", "witness-observation", "witness-composition", "disagreement-bridge"):
    bash(package + "/verify.sh")
for package in ("clock-free", "memory-from-composition", "persistent-memory",
                "measurement-memory", "parity-frontier", "order-rank", "gravity-record-dynamics"):
    bash(package + "/replay.sh")
for package in ("focusing", "geometry", "reverse", "falsification"):
    bash("minimum-recovery/" + package + "/replay.sh", v6)
bash("admissible-operations/verify-probe.sh")
bash("Otherness-Propagation/checks.sh")
bash("clock-free/Formal/replay.sh", v6)
bash("clock-free/GridLean/replay.sh", v6)
bash("measurement-memory/Formal/replay.sh", v6)
bash("persistent-memory/Formal/replay.sh", v6)
bash("Obeliskal-Theory/checks/block/check.sh", v6)
for group in ("General", "Loop", "SensorProof"):
    bash("Obeliskal-Theory/checks/" + group + "/replay.sh", v6)
jobs["memory-without-readout/Cuts.lean"] = (
    workspace / "memory-without-readout", ["lean", "-DwarningAsError=true", "Cuts.lean"])
for package in ("memory-without-readout", "admissible-operations", "joint-record-memory"):
    jobs[f"{package}/check.py"] = (workspace / package, ["python3", "-B", "check.py"])

logs = here / "replays"
logs.mkdir(exist_ok=True)


def run(item):
    path, (cwd, command) = item
    log = logs / (path.replace("/", "__") + ".log")
    start = time.monotonic()
    with log.open("w") as sink:
        if not (workspace / path).is_file():
            sink.write("Missing entry point: " + path + "\n")
            result = "MISSING"
        else:
            try:
                proc = subprocess.run(command, cwd=cwd, stdout=sink, stderr=subprocess.STDOUT,
                                      env=dict(os.environ, PYTHONDONTWRITEBYTECODE="1"), timeout=240)
                result = str(proc.returncode)
            except subprocess.TimeoutExpired:
                result = "TIMEOUT"
    row = path, result, round(time.monotonic() - start, 1), str(log.relative_to(here))
    print(*row, sep="\t", flush=True)
    return row


subset = {path: jobs[path] for path in sys.argv[1:]} if len(sys.argv) > 1 else jobs
with concurrent.futures.ThreadPoolExecutor(max_workers=2) as pool:
    rows = list(pool.map(run, subset.items()))
ledger = os.environ.get("AUDIT_LEDGER", "followups.tsv" if len(sys.argv) > 1 else "replays.tsv")
with (here / ledger).open("w", newline="") as stream:
    out = csv.writer(stream, delimiter="\t", lineterminator="\n")
    out.writerow(("entry_point", "exit", "seconds", "log"))
    out.writerows(rows)
