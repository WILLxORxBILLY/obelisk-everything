"""Run fixed jobs via the installed CLI. Print TSV evidence without experiment content."""

import concurrent.futures
import hashlib
import json
import subprocess
import sys
from pathlib import Path

from obelisk_local.native import JOBS

ROOT = Path(__file__).resolve().parents[1]


def replay(job):
    proc = subprocess.run(
        [str(ROOT / "obelisk"), "run", "native_replay"],
        input=json.dumps({"job": job}).encode(),
        cwd="/",
        capture_output=True,
        timeout=150,
        check=True,
    )
    result = json.loads(proc.stdout)
    if result.get("job") != job or result["source"] != JOBS[job][0]:
        raise RuntimeError("Missing or inconsistent replay result for " + job)
    output = result.get("output_tail", "")
    generated = result.get("generated", [])
    if result.get("status") == "completed" and not output and not generated:
        raise RuntimeError("Empty result for " + job)
    if any(s in proc.stdout for s in [b"/Users/", b"/private/var/folders/", b"/home/"]):
        raise RuntimeError("Unsanitized run for " + job)
    row = (
        job,
        result["status"],
        result.get("exit_code"),
        result.get("executed_sha256"),
        result.get("output_bytes"),
        len(generated),
        hashlib.sha256(output.encode()).hexdigest(),
    )
    print(*row, sep="\t", flush=True)
    return result["status"] == "completed"


if __name__ == "__main__":
    jobs = sys.argv[1:] or list(JOBS)
    if not set(jobs) <= JOBS.keys():
        raise SystemExit("Expected only IDs listed by native_jobs.")
    print(
        "job",
        "status",
        "exit",
        "entry_sha256",
        "output_bytes",
        "generated_previews",
        "tail_sha256",
        sep="\t",
        flush=True,
    )
    with concurrent.futures.ThreadPoolExecutor(max_workers=4) as pool:
        passed = list(pool.map(replay, jobs))
    raise SystemExit(0 if all(passed) else 1)
