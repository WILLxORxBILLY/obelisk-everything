#!/usr/bin/env bash
set -euo pipefail
export PYTHONDONTWRITEBYTECODE=1
: "${B:?absolute path to obelisk-lang}"
python capacity.py
python generate.py
lean --trust=0 -DwarningAsError=true Capacity.lean
python check.py
