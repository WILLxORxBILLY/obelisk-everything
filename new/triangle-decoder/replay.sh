#!/usr/bin/env bash
set -euo pipefail
export PYTHONDONTWRITEBYTECODE=1
: "${B:?Set B to obelisk-lang}"
: "${SRC:?Absolute path of pinned 27}"
python schedule.py
python decoder.py
python ports.py
python compile.py
lean --trust=0 -DwarningAsError=true Decision.lean
lean --trust=0 -DwarningAsError=true ../oriented-contact/Triple.lean
lean --trust=0 -DwarningAsError=true "$SRC/Deadline.lean"
python "$SRC/physical.py"
python plot.py
