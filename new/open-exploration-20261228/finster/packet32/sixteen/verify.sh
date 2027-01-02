#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
python3 -B check.py
python3 -B native.py
lean -j1 Orbit.lean
