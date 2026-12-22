#!/usr/bin/env python3
"""Scan the certificate, compile it, then compile its public API smoke test."""
from __future__ import annotations

import os
from pathlib import Path
import re
import subprocess
import sys

ROOT = Path(__file__).resolve().parent
SOURCE = ROOT / "ObeliskRepair.lean"
SMOKE = ROOT / "RepairSmoke.lean"
LEAN = Path("/Users/founder/exports/obelisk-proof-2026-09-20_072235/workstreams/07-formal/toolchain/lean-4.34.0-darwin_aarch64/bin/lean")

text = SOURCE.read_text(encoding="utf-8")
forbidden = re.findall(r"(?m)^\s*(?:axiom\s+|.*\b(?:sorry|admit)\b)", text)
if forbidden:
    print(f"SOURCE SCAN FAILED: forbidden declarations/terms: {forbidden}")
    sys.exit(2)

theorems = re.findall(r"(?m)^\s*(?:private\s+)?theorem\s+([A-Za-z0-9_'.]+)", text)
printed = re.findall(r"(?m)^\s*#print axioms\s+([A-Za-z0-9_'.]+)", text)
missing = [name for name in theorems if not any(p == name or p.endswith("." + name) for p in printed)]
if missing:
    print(f"SOURCE SCAN FAILED: theorem(s) lack #print axioms: {missing}")
    sys.exit(3)

print(f"SOURCE SCAN OK: {len(theorems)} theorem declarations; all have #print axioms")
print("SOURCE SCAN OK: no sorry, admit, or custom axiom declaration")

env = os.environ.copy()
env["LEAN_PATH"] = str(ROOT)
commands = [
    [str(LEAN), "-o", "ObeliskRepair.olean", "ObeliskRepair.lean"],
    [str(LEAN), "RepairSmoke.lean"],
]
for command in commands:
    print("COMMAND:", " ".join(command))
    result = subprocess.run(command, cwd=ROOT, env=env, text=True,
                            stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
    if result.stdout:
        print(result.stdout, end="" if result.stdout.endswith("\n") else "\n")
    print(f"EXIT: {result.returncode}")
    if result.returncode != 0:
        sys.exit(result.returncode)
print("VERIFICATION OK")
