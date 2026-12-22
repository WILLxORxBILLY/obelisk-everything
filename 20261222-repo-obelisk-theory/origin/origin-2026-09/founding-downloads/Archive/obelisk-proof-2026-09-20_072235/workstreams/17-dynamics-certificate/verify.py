#!/usr/bin/env python3
"""Reproducible kernel verifier for DynamicsCertificate.lean."""
from __future__ import annotations

import hashlib
import json
import os
from pathlib import Path
import subprocess
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
PROJECT = ROOT / "workstreams/12-real-analysis-certificate/mathlib4"
LEAN_BIN = ROOT / "workstreams/07-formal/toolchain/lean-4.34.0-darwin_aarch64/bin"
SOURCES = [HERE / "APIQueries.lean", HERE / "DynamicsCertificate.lean"]
FORBIDDEN = ["sorry", "admit", "native_decide"]

env = os.environ.copy()
env["PATH"] = str(LEAN_BIN) + os.pathsep + env.get("PATH", "")
records = []
overall = 0
for source in SOURCES:
    text = source.read_text(encoding="utf-8")
    lowered = text.lower()
    hits = [token for token in FORBIDDEN if token in lowered]
    proc = subprocess.run(
        ["lake", "env", "lean", str(source)],
        cwd=PROJECT,
        env=env,
        text=True,
        stdout=subprocess.PIPE,
        stderr=subprocess.STDOUT,
    )
    ok = proc.returncode == 0 and not hits
    if not ok:
        overall = 1
    records.append({
        "source": str(source),
        "sha256": hashlib.sha256(source.read_bytes()).hexdigest(),
        "forbidden_hits": hits,
        "lean_exit": proc.returncode,
        "output": proc.stdout,
        "verified": ok,
    })

print(json.dumps({"verified": overall == 0, "records": records}, indent=2))
sys.exit(overall)
