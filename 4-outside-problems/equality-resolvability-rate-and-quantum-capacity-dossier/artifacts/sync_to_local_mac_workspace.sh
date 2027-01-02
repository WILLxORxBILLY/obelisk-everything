#!/usr/bin/env bash
# Safe offline helper to sync this unpacked dossier folder into the local Mac problem workspace
# while leaving all 9 top-level externally sanitized files (POST.md, finding_payload.json,
# reproduce_finding.py, and the 6 standalone .lean files) 100% untouched.
set -euo pipefail

SRC_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DEST_DIR="/Users/will/open-probs/equality-resolvability-rate-and-quantum-capacity/dossier"

mkdir -p "$DEST_DIR"
cp -R "$SRC_DIR/"* "$DEST_DIR/"
echo "Synced full dossier cleanly into: $DEST_DIR"
