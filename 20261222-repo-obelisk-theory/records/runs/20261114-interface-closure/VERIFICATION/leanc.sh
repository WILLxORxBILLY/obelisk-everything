#!/bin/sh
# tracker #226 (interface closure).  Compile InterfaceClosureLemmas.lean standalone against the main
# checkout's prebuilt Mathlib.  Reads the main checkout, writes nothing there, runs no lake command,
# downloads nothing.
# Usage:  sh leanc.sh            (prints one axiom line per theorem; exit code 0 on success)
set -e
HERE="$(cd "$(dirname "$0")" && pwd)"
B=/Users/will/Developer/obelisk/theory/proofs/lean/.lake
LP="$B/build/lib/lean"
for p in Cli LeanSearchClient Qq aesop batteries importGraph mathlib plausible proofwidgets; do
  LP="$LP:$B/packages/$p/.lake/build/lib/lean"
done
LEAN_PATH="$LP" /Users/will/.elan/toolchains/leanprover--lean4---v4.34.0/bin/lean "$HERE/InterfaceClosureLemmas.lean"
