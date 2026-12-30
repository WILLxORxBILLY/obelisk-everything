#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1
unset PYTHONOPTIMIZE
: "${B:?Supply the absolute path to the pinned interpreter}"
[[ "$B" == /* && -x "$B" ]]
mkdir -p evidence
lean --version
python3 --version
if [[ ${CHECK_REFS:-0} == 1 ]]; then
  python3 -B peers/extract.py
fi
bash peers/verify.sh | tee evidence/peers.log
bash closure/verify.sh | tee closure/replay.log
bash context/verify.sh | tee context/replay.log
bash dictionary/verify.sh
bash spine/verify.sh | tee evidence/spine.log
python3 -B render.py | tee evidence/browser.log
if grep 'sorryAx' evidence/{peers,spine}.log closure/replay.log context/replay.log dictionary/evidence/lean.log; then exit 1; fi
echo 'Reports 14–18 and pinned component replays passed.'
