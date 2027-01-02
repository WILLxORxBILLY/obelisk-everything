#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
python3 -B check.py | diff check.log -
lean -DwarningAsError=true Product.lean | diff lean.log -
echo "PASS product selection, native Bell sectors, helper coupling and seven Lean components"
