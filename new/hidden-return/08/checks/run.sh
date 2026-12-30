#!/bin/sh
set -eu
export PYTHONDONTWRITEBYTECODE=1 LEAN_PATH="$1/lean" PYTHONPATH=.
mkdir "$1/baseline"
cp -R ../04 ../05 ../06 ../07 "$1/baseline/"
(cd "$1/baseline/07" && sh checks/run.sh "$1" >checks/run.log && sha256sum --quiet -c SHA256SUMS && python3 checks/pooled.py)
echo '07 and 06 baseline replays matched, including both ordered device checks'
sh checks/native.sh "$1"
sh checks/proof.sh "$1"
if grep -En 'sorryAx|native_decide|^axiom |^opaque |\bsorry\b|\badmit\b' native/*lean native/*checked.log; then exit 1; fi
python3 device.py "$1"
rustc -D warnings -C overflow-checks=yes -O checks/independent.rs -o "$1/check08"
"$1/check08" "$1"
python3 experiments.py
