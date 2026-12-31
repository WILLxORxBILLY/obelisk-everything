#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1
python3 --version
python3 native_gen.py
python3 verify.py
node --version
node controls/verify.mjs | diff -u controls/counts.tsv -
echo "Receipt verifier matched all 10 table rows"
lean --version
log=$(lean Network.lean)
echo "$log"
[[ $(grep -c 'does not depend on any axioms' <<<"$log") == 7 ]]
[[ $(grep -Fc 'depends on axioms: [propext, Classical.choice, Quot.sound]' <<<"$log") == 2 ]]
! grep -q 'sorryAx' <<<"$log" || exit 1
python3 native_check.py "${B:?Set B to an absolute path to obelisk-lang}"
if [[ ${CHECK_UI:-1} == 1 ]]; then python3 browser_check.py; fi
if [[ ${CHECK_PLATES:-1} == 1 ]]; then
    dest=$(mktemp -d)
    cp plates.py verify.py "$dest/"
    (cd "$dest" && python3 plates.py)
    diff -qr plates "$dest/plates"
    echo "Four plate files reproduced byte for byte"
fi
echo "Replay complete"
