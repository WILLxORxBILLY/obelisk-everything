#!/bin/sh
set -eu
cd "$(dirname "$0")"
python3 -B native.py
lean -j1 Tube.lean
