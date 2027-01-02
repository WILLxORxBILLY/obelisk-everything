#!/usr/bin/env bash
set -euo pipefail
: "${B:?set B to obelisk-lang}"
lean --trust=0 -DwarningAsError=true Haar.lean
python -B check.py
