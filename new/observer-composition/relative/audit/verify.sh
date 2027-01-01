#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE
sha256sum -c --quiet inputs.sha256
python3 -B echo.py
python3 -B crossing.py
