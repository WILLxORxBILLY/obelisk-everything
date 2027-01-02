#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
: "${REPO:?source repository}" "${BIN:?native CLI}" "${M:?mathlib}" "${SWIFTC:?Swift compiler}"
sha256sum --quiet -c SHA256SUMS
test "$(git -C "$REPO" rev-parse '50d438997^{commit}')" = 50d438997cea195fe69162715aee8b94fe0c14a6
python3 -IB pins.py "$REPO"
( cd ../fives26; sha256sum --quiet -c SHA256SUMS )
d=$(mktemp -d)
trap 'rm -rf "$d"' EXIT
bash ../fives26/replay.sh >"$d/prev" & prev=$!
bash filters/replay.sh >"$d/filter" & filt=$!
bash peer/replay.sh
bash core/replay.sh
bash formal/replay.sh
bash history/replay.sh
python3 -IB lines.py "$BIN"|diff -u lines.log -
python3 -IB six.py "$BIN"|diff -u six.log -
echo 'PASS Lines and Six including 13 verdict pairs and all 64 perturbation masks'
bash atlas/replay.sh
wait "$filt"
cat "$d/filter"
wait "$prev"
diff -u <(LC_ALL=C sort previous.log) <(LC_ALL=C sort "$d/prev")
sha256sum --quiet -c SHA256SUMS
echo 'PASS unchanged Report 26 regression including 25 and 24, and Report 27 manifest'
