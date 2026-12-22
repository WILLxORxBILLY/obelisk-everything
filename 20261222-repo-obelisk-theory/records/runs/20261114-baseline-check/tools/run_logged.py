#!/usr/bin/env python3
"""Run a command from the repository root and keep its whole output and exit code in a log (tracker #229, ratchet).
Usage: run_logged.py LOG -- COMMAND..."""
import subprocess
import sys
from datetime import datetime, timezone
from pathlib import Path

ROOT = Path(__file__).resolve().parents[4]
log, command = Path(sys.argv[1]), sys.argv[sys.argv.index("--") + 1:]
started = datetime.now(timezone.utc).isoformat(timespec="seconds")
done = subprocess.run(command, cwd=ROOT, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)
finished = datetime.now(timezone.utc).isoformat(timespec="seconds")
log.write_text(f"$ {' '.join(command)}\n# started {started}, finished {finished}, exit {done.returncode}\n\n"
               + done.stdout, encoding="utf-8")
print(f"exit {done.returncode}; log {log}")
sys.exit(done.returncode)
