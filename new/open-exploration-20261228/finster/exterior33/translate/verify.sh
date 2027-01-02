#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
python3 -B check.py
python3 -B sizes.py
python3 -B replay.py
python3 -B native.py
lean -j1 Leak.lean
