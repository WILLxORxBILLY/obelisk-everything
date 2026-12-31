#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
test -n "$LEAN36"
"$LEAN36" --version | grep -F 4.36.0
work=$(mktemp -d)
trap 'rm -f "$work"/ManyQuestions.lean "$work"/ManyQuestions.olean "$work"/ManyQuestions.log; rmdir "$work"' EXIT
rev=531d20f7fb660a8cfdeba99df274367bb9621eba
git show "$rev:obl-20261223/checks/ManyQuestions.lean" > "$work/ManyQuestions.lean"
git show "$rev:obl-20261223/checks/ManyQuestions.log" | diff -u ManyQuestions.log -
(
  cd "$work"
  echo "628de4b4096621e3ac8f104c01caebc2fa37822a9c7ccd32805a03b3a983584a  ManyQuestions.lean" | sha256sum -c -
  "$LEAN36" -DwarningAsError=true -o ManyQuestions.olean ManyQuestions.lean > ManyQuestions.log
)
diff -u ManyQuestions.log "$work/ManyQuestions.log"
LEAN_PATH="$work" "$LEAN36" -DwarningAsError=true Spin.lean | diff -u Spin.log -
OPENBLAS_NUM_THREADS=1 python3 -I spin.py | diff -u ensembles.log -
echo 'Q1–Q3 finite controls and Lean replay passed'
