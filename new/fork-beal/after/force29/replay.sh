#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
: "${REPO:?absolute git object store}" "${M:?Mathlib}" "${BIN:?debug CLI}" "${SWIFTC:?Swift compiler}"
FAST="${FAST:-$BIN}"
t=$(mktemp -d)
trap 'rm -rf "$t"' EXIT
sha256sum --quiet -c SHA256SUMS
python3 -IB pins.py "$REPO" ${V6:+"$V6"}
if [[ "${1:-}" != --current ]];then
    bash ../shared28/replay.sh >"$t/prior" & prior=$!
fi
bash stage2.sh >"$t/census" 2>&1 & census=$!
(
    cd geometry
    lean -DwarningAsError=true Cover.lean|diff -u lean.log -
    lean -DwarningAsError=true Direct.lean|diff -u direct-lean.log -
    python3 -IB direct.py "$FAST"|diff -u direct.log -
    echo "PASS direct signed recovery, 34560 state trials, 382 local rows and 6 native verdict pairs"
    python3 -IB verify.py "$FAST"|diff -u verify.log -
    python3 -IB peer.py "$REPO" "$FAST"|diff -u peer.log -
) & peer=$!
bash stage1.sh
python3 -IB free.py|diff -u free.json -
lean -DwarningAsError=true Free.lean|diff -u free.log -
python3 -IB exception.py "$BIN"|diff -u exception.log -
echo 'PASS 50 more sizes and 145 verdict pairs on both exceptional widths'
lean -DwarningAsError=true Section.lean|diff -u section.log -
python3 -IB inverse.py "$BIN"|diff -u inverse.log -
python3 -IB check2.py "$REPO"|diff -u check2.log -
python3 -IB guard.py "$REPO"|diff -u guard.log -
echo 'PASS 231 inverse rounds, 24 verdict pairs, 13 deletions, 1024 guarded inputs, two nullspace algorithms'
bash wave.sh
wait "$census"
diff -u census.log "$t/census"
cat "$t/census"
wait "$peer"
echo 'PASS geometry 4320 states, 4050 demands and 8 signed panel optima, 192 native verdict pairs plus 2426 peer pairs'
if grep -En 'sorry|admit|unsafe|native_decide|^axiom' *.lean geometry/*.lean {energy,section,saturation,free}.log geometry/{lean,direct-lean}.log;then exit 1;fi
echo 'PASS 29 Lean dependency prints'
(cd atlas
 python3 -IB build.py|diff -u build.log -
 python3 -IB render.py|diff -u render.log -
 tail -1 render.log)
if [[ -n "${prior:-}" ]];then
    wait "$prior"
    diff -u <(LC_ALL=C sort prior.log) <(LC_ALL=C sort "$t/prior")
    echo 'PASS unchanged earlier chain 24–28'
fi
sha256sum --quiet -c SHA256SUMS
echo 'PASS Report 29 manifest'
