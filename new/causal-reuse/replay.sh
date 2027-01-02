#!/usr/bin/env bash
set -euo pipefail
export PYTHONDONTWRITEBYTECODE=1
: "${B:?absolute obelisk-lang}"
: "${SRC:?absolute path to 27}"
python causal.py
python bridge.py
python control.py
lean --trust=0 -DwarningAsError=true Control.lean
lean --trust=0 -DwarningAsError=true ../phase-orbits/Orbit.lean
lean --trust=0 -DwarningAsError=true "$SRC/Deadline.lean"
python ../triangle-decoder/ports.py
python "$SRC/physical.py"
python plot.py
