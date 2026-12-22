#!/bin/sh
# tracker #37: runs simulate_research_check.py on the committed tree, before and after the contract refresh, plus the
# negative controls. Usage: sh run_simulations.sh <repo root>
# Theory files and the frozen research_contract.json are always read from the committed tree (git show <rev>:path).
# "# exit" is the simulator's process exit (always 0); the verdict is each run's "status" field.
R="$1"; D="$(cd "$(dirname "$0")" && pwd)"; SIM="$D/simulate_research_check.py"; NEW="$R/.github/scripts/research_contract.current-edition.json"
run() { echo "# $1"; shift; python3 -I "$SIM" "$R" "$@"; echo "# exit $?"; }
echo "# tracker #37: simulate_research_check.py outputs. Generated $(date -u +%Y-%m-%dT%H:%M:%SZ); HEAD $(git -C "$R" rev-parse HEAD)."
echo "# The node script check_research.mjs was NOT run (node_modules not installed). Simulated parts only."
run "control: 21b654b^ (before the TC-020 carrier edits), its contract, pre-#37 checker" --rev '21b654b^'
run "BEFORE: ee243e4~1 (the tree before tracker #37), its contract, pre-#37 checker" --rev 'ee243e4~1'
run "AFTER, pre-#37 checker: committed theory at HEAD + working-tree contract, checker semantics before #37 (block ignored)" --rev HEAD --contract-file "$NEW"
run "AFTER, ee243e4 checker (proposed-check_research.patch only): committed theory at HEAD + working-tree contract" --rev HEAD --contract-file "$NEW" --semantics refresh-v1
run "AFTER, finished tree: committed theory at HEAD + working-tree contract, checker now on this branch (ee243e4 + hardening-check_research.patch, guard A included)" --rev HEAD --contract-file "$NEW" --semantics refresh
run "NEGATIVE CONTROL 1: 21b654b^ theory + working-tree contract, finished checker (pre-TC-020 text and old phrases must fail)" --rev '21b654b^' --contract-file "$NEW" --semantics refresh
run "ADVERSARIAL (a), ee243e4 checker: empty replacement for '1. **Constraints organize.**', phrase deleted from the companion (the hole: passes)" --rev HEAD --contract-file "$D/adversarial-empty-replacement.json" --delete-from-companion '1. **Constraints organize.**' --semantics refresh-v1
run "NEGATIVE CONTROL 2 = ADVERSARIAL (a), finished checker: must fail" --rev HEAD --contract-file "$D/adversarial-empty-replacement.json" --delete-from-companion '1. **Constraints organize.**' --semantics refresh
run "ADVERSARIAL (b), ee243e4 checker: section 9 mapped onto section 2 with section 2's digest (the hole: passes)" --rev HEAD --contract-file "$D/adversarial-heading-alias.json" --semantics refresh-v1
run "NEGATIVE CONTROL 3 = ADVERSARIAL (b), finished checker: must fail" --rev HEAD --contract-file "$D/adversarial-heading-alias.json" --semantics refresh
run "ADVERSARIAL (c), e83add1 checker (first hardening, no guard A): section 9 mapped onto 'Research connections' with its digest, section 9 prose rewritten (the hole: passes)" --rev HEAD --contract-file "$D/adversarial-unpinned-alias.json" --theory-old 'No particular driving law is selected' --theory-new 'A particular driving law is selected' --semantics refresh-v2
run "NEGATIVE CONTROL 4 = ADVERSARIAL (c), finished checker: must fail" --rev HEAD --contract-file "$D/adversarial-unpinned-alias.json" --theory-old 'No particular driving law is selected' --theory-new 'A particular driving law is selected' --semantics refresh
