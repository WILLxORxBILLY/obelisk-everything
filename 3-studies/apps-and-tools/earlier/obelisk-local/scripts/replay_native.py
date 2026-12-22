"""Run the original ten v6 checks via the same broker used for MCP."""

import json
import subprocess
from pathlib import Path

from obelisk_local.native import BUILTINS

ROOT = Path(__file__).resolve().parents[1]


def main():
    for job, source in BUILTINS.items():
        if not source.startswith("engine/"):
            continue
        print("Running", job, flush=True)
        p = subprocess.run(
            [str(ROOT / "obelisk"), "run", "native_replay"],
            input=json.dumps({"job": job}),
            text=True,
            capture_output=True,
            cwd="/",
            timeout=150,
            check=True,
        )
        record = json.loads(p.stdout)
        output = record.get("output_tail", "")
        if record.get("status") != "completed" or "skipped=" in output:
            raise SystemExit("Failed or skipped suite " + job)
        print(output[-350:], flush=True)
    print("All ten original engine checks completed.")


if __name__ == "__main__":
    main()
