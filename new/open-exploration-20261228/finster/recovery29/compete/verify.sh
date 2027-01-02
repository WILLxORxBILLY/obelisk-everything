#!/bin/sh
set -eu
cd "$(dirname "$0")"
python3 check.py
lean Core.lean
