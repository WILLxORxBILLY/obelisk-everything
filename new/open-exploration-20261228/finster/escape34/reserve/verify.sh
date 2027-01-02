#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
python3 -B check.py
python3 -B replay.py
lean -j1 Reserve.lean
