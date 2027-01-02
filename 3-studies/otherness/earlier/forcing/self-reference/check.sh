#!/bin/bash
set -euo pipefail
d=$(cd "$(dirname "$0")" && pwd)
cd "${1:-$HOME/Developer/obelisk-v6}"
export LEAN_PATH="$PWD/.lake/build/lib/lean:$(echo "$PWD"/.lake/packages/*/.lake/build/lib/lean | tr ' ' ':')"
lean --version
lean -j2 -DwarningAsError=true "$d/Memory.lean"
python3 -B "$d/audit.py"
