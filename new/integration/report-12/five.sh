#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE OB_PATH
for diagram in eleven twelve; do
  echo "$diagram"
  OB_PATH=$diagram python3 -B contact.py
done
python3 -B reject.py
