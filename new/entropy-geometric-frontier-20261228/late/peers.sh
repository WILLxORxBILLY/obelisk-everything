#!/usr/bin/env bash
set -euo pipefail
p=$(mktemp -d "${TMPDIR:-/tmp}/late.peer.XXXXXXXX")
trap 'rm -rf -- "$p"' EXIT
mkdir -p "$p/certificates"
git show a2818a12e0a5b9ebb993f1898b7a674d18d72cc6:new/paper-frontier/10/receipt.py >"$p/receipt.py"
for f in echo.py price.py extremal.py certificates/{price,extremal}.json; do
  git show "4a01c260aafc9da7c4b1079589cdcf51b2412e9c:new/integration/report-18/$f" >"$p/$f"
done
cd "$p"
export OPENBLAS_NUM_THREADS=1
for a in receipt price extremal;do python3 -B "$a.py";done
