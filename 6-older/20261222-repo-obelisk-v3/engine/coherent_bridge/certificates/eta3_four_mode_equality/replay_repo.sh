#!/bin/sh
# Replay the archived closing checks with the repository's sibling checker.
set -eu

bundle=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
engine=$(CDPATH= cd -- "$bundle/../.." && pwd)
python=${1:-"$engine/../../.venv/bin/python"}

export PYTHONPATH="$engine${PYTHONPATH:+:$PYTHONPATH}"
unset PYTHONOPTIMIZE
for check in nonzero_curvature nonzero_tangent nonzero_signed negative_normalized negative_normalized_alt; do
    "$python" -B "$bundle/$check.py" "$bundle"
done
