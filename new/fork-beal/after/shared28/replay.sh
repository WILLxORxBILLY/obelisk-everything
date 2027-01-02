#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
: "${REPO:?git source object store}" "${M:?mathlib}" "${BIN:?Rust CLI}" "${SWIFTC:?Swift compiler}"
t=$(mktemp -d)
trap 'rm -rf "$t"' EXIT
sha256sum --quiet -c SHA256SUMS
python3 -IB pins.py "$REPO" ${V6:+"$V6"}
bash ../dual27/replay.sh >"$t/previous" & prior=$!
(
  export LEAN_PATH="$t:$M/.lake/build/lib/lean"
  for lib in "$M"/.lake/packages/*/.lake/build/lib/lean; do export LEAN_PATH="$LEAN_PATH:$lib";done
  lean -j2 -R ../price25 -o "$t/Closure.olean" ../price25/Closure.lean >"$t/closure"
  lean -j2 -DwarningAsError=true Transport.lean |diff -u transport.log -
  lean -j2 -DwarningAsError=true Factor.lean |diff -u factor.log -
  lean -j2 -DwarningAsError=true Isotropic.lean |diff -u iso-lean.log -
  if grep -En 'sorry|admit|unsafe|native_decide|^axiom' *.lean historical/*.lean transport.log factor.log iso-lean.log historical/lean.log;then exit 1;fi
) & proof=$!
python3 -IB core.py "$REPO" "$SWIFTC" | diff -u core.log -
echo 'PASS original Core repair, 15 compiled graphs executed twice on 2853 row outputs'
python3 -IB panel.py "$BIN" "$REPO" |diff -u panel.log -
echo 'PASS 3938 native transcripts, 34 verdict pairs, 33264 packet words, all 47 forty-bit syndromes'
python3 -IB isotropic.py ../dual27/filters |diff -u iso.log -
python3 -IB anchors.py "$BIN" |diff -u anchors.log -
echo 'PASS paid-mask cut, 2048 formal rows, 5 verdict pairs, coupled-pair anchor census'
bash historical/replay.sh
wait "$proof"
echo 'PASS 16 new Lean dependency checks incl. same-formula controls, 91 new native verdict pairs'
(cd atlas;python3 -IB build.py|diff -u build.log -;python3 -IB render.py|diff -u render.log -;tail -1 render.log)
wait "$prior"
diff -u <(LC_ALL=C sort previous.log) <(LC_ALL=C sort "$t/previous")
sha256sum --quiet -c SHA256SUMS
echo 'PASS Report 28 SHA256SUMS and unchanged prior chain 24–27'
