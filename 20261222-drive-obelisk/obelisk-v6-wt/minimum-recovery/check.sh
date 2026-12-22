#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
lean --version
env -u LEAN_PATH lean -DwarningAsError=true --run Verify.lean ObeliskRecovery.olean All.lean
python3 controls.py
