#!/bin/bash
# the frozen copy at the present commit: only the deep pass and the two quoted sources are on disk
set -e
S=SCRATCH/build; W=$S/wt; H=$(git -C REPO rev-parse HEAD)
cd $W
git update-ref --no-deref HEAD $H
git read-tree $H
git ls-files -z | grep -zv "^deep-pass-20261222/\|sources/spec/" | git update-index -z --skip-worktree --stdin
git checkout -q $H -- deep-pass-20261222
git clean -fdq deep-pass-20261222
git update-index -q --refresh || true
git status --short | head -5
git log -1 --format='frozen at %h'
