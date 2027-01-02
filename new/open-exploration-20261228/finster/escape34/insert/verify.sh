#!/bin/bash
set -eu
cd "$(dirname "$0")"
sha256sum cells.json
python3 -B exact.py
python3 -B replay.py
python3 -B controls.py
lean -j1 Coupon.lean
