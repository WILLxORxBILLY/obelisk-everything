#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
python3 -B check.py
lean -j1 Tangent.lean
