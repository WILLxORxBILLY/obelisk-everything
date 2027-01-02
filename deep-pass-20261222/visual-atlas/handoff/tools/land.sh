#!/bin/bash
# after a full check that passed in the frozen copy: put its log into the commit, move my branch there, push. Work in the main folder stays as it is
set -e
S=SCRATCH/build; V=deep-pass-20261222/visual-atlas; M=REPO; B=claude/obelisk-visual-atlas-20270101
tail -1 $S/wt/$V/CHECKS.log | grep -q "^PASS" || { echo "the log does not end with PASS"; exit 1; }
cd $S/wt
test "$(git rev-parse HEAD)" = "$(git -C $M rev-parse HEAD)" || { echo "the frozen copy is not at my branch"; exit 1; }
git add $V/CHECKS.log $V/data/checks.js
test -z "$(git diff --name-only)" || { echo "other files changed in the frozen copy:"; git diff --name-only | head; exit 1; }
git commit -q --amend --no-edit
X=$(git rev-parse HEAD)
cp $V/CHECKS.log $M/$V/CHECKS.log; cp $V/data/checks.js $M/$V/data/checks.js
cd $M
test "$(git branch --show-current)" = "$B" || { echo "not on my branch"; exit 1; }
git reset -q $X
git push -q -u origin $X:refs/heads/$B
git fetch -q origin $B
echo "pushed $(git log origin/$B -1 --format='%h %s' | cut -c1-120)"
tail -1 $V/CHECKS.log
