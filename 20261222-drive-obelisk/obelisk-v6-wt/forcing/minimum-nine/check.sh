#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
lean --version
lean -DwarningAsError=true Return.lean
python3 -B audit.py
