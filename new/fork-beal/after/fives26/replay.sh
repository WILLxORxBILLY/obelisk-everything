#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
: "${REPO:?git source}" "${BIN:?native CLI}" "${SWIFTC:?Swift compiler}" "${M:?built mathlib}"
sha256sum --quiet -c SHA256SUMS
test "$(git -C "$REPO" rev-parse 340595953^{commit})" = 3405959537786e39bca0db024bb2e4d667b35519
( cd ../price25;sha256sum --quiet -c SHA256SUMS )
# The previous replay runs three independent checks, so compare the exact line multiset.
prior=$(mktemp)
trap 'rm -f "$prior"' EXIT
bash ../price25/replay.sh >"$prior" & old=$!
(cd zero; python3 -IB check.py |diff -u check.log -)
echo 'PASS local differences and mixed determinant residue controls'
bash native/replay.sh
bash formal/replay.sh
bash corners/replay.sh
bash probes/replay.sh
bash atlas/replay.sh
wait "$old"
diff -u <(LC_ALL=C sort previous.log) <(LC_ALL=C sort "$prior")
echo 'PASS Report 25 historical regression'
sha256sum --quiet -c SHA256SUMS
( cd ../price25;sha256sum --quiet -c SHA256SUMS )
echo 'PASS Report 26 and unchanged Report 25 manifests'
