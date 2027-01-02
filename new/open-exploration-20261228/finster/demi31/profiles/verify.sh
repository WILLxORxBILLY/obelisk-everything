#!/bin/sh
set -eu
cd "$(dirname "$0")"
: "${B:?Set B to the obelisk-lang executable}"
python3 -B check.py
python3 -B replay.py
python3 -B native.py
lean -j1 Stress.lean
