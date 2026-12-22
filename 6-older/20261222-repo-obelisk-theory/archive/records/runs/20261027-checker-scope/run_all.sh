#!/bin/sh
# tracker #41: runs every check of this record against one checkout and writes one output file per step.
# Usage: sh run_all.sh <checkout root> <label> <output dir> <empty scratch dir>
# The three packages are resolved from the already-installed folder below (nothing installed or copied);
# resolve_external_modules.mjs maps only the bare names markdown-it, katex and github-slugger.
C="$1"; L="$2"; O="$3"; T="$4"
D="$(cd "$(dirname "$0")" && pwd)"; P=/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-handover-a8d468/records/runs/20261026-research-contract
export OBELISK_NODE_MODULES=/Users/founder/Developer/canonicle/oversight/obelisk/.github/scripts/node_modules
export NODE_OPTIONS="--import $D/resolve_external_modules.mjs"
mkdir -p "$O" "$T"
hdr() { echo "# tracker #41, $L: $1"; echo "# $(date -u +%Y-%m-%dT%H:%M:%SZ); checkout $C; HEAD $(git -C "$C" rev-parse HEAD); git status --short: $(git -C "$C" status --short | tr '\n' ' ')"; echo "# node $(node --version); python3 $(python3 --version 2>&1); NODE_OPTIONS=$NODE_OPTIONS; OBELISK_NODE_MODULES=$OBELISK_NODE_MODULES"; echo "# cmd (cwd $C): $2"; }
step() { f="$1"; shift; d="$1"; shift; { hdr "$d" "$*"; (cd "$C" && "$@") 2>&1; echo "# exit $?"; } > "$O/$f"; }
step 01-cli.txt "check_research.mjs CLI" node .github/scripts/check_research.mjs
step 02-node-test-research.txt "node --test test_research.mjs" node --test .github/scripts/test_research.mjs
step 03-node-test-all-mjs.txt "node --test on every test_*.mjs (as check_all.py's render-guards)" sh -c 'node --test .github/scripts/test_*.mjs'
step 04-harness.json.txt "real_check_harness.mjs (CLI main block, deviations recorded)" node "$D/real_check_harness.mjs" "$C"
step 05-negative-controls.txt "real_negative_controls.mjs" node "$D/real_negative_controls.mjs" "$C" "$T/nc"
step 06-katex-0.19.0-theory-tokens.txt "#37 katex_render_check.mjs with the real katex 0.19.0 on #37's theory-math-tokens.json" node "$P/katex_render_check.mjs" "$OBELISK_NODE_MODULES/katex/dist/katex.mjs" "$P/theory-math-tokens.json"
step 07-register-check.txt "claims_register.py check (never build)" python3 -I .github/scripts/claims_register.py check
step 08-check-docs.txt "check_docs.py" python3 -I .github/scripts/check_docs.py
step 09-python-checker-tests.txt "python3 -m unittest discover -s .github/scripts -p 'test_*.py'" python3 -m unittest discover -s .github/scripts -p 'test_*.py'
step 10-compare-with-simulation.txt "compare_with_simulation.mjs (real checker vs #37 simulation, line by line)" node "$D/compare_with_simulation.mjs" "$C" "$O"
