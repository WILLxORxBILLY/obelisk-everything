#!/bin/sh
set -eu
umask 077
cd "$(dirname "$0")"
lean_bin="$HOME/.elan/toolchains/leanprover--lean4---v4.36.0/bin/lean"
"$lean_bin" -j1 -DwarningAsError=true Continuations.lean > lean.log
cat lean.log
if grep -Eq 'sorryAx|ofReduceBool|ofReduceNat' lean.log; then exit 1; fi
../obelisk-local/.runtime/bin/python -I -B run.py
