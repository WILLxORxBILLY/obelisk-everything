#!/bin/sh
# SPDX-License-Identifier: MIT
# Move main forward to a checked commit, push it, and wait for what GitHub says (tracker #236, 2026-11-14).
#
#   sh .github/scripts/push_main.sh <commit> [remote]      (run from a working copy, never from the root folder)
#
# Why this exists: on 2026-11-14 nine pushes to main went out on green local checks while GitHub's workflows
# failed on every one, each failure mailed to Will. A push is finished when GitHub is green for that commit,
# not when `git push` returns. This script, in order:
#   1. refuses unless <commit> is checked out here, the working copy is clean, <commit> is a fast-forward of
#      the remote's main, and `gh` can read the repository (so the result can be read afterwards);
#   2. runs the local checks on it itself: `make check` and `check_all.py` (both must exit 0), then
#      check_ci_parity.py against the remote being pushed to;
#   3. pushes the commit to the remote's main, and only then moves local main (inside the root folder when it
#      has main checked out, so its files move too): a refused push leaves local main where it was;
#   4. waits until GitHub has started its runs for the commit (the Architecture workflow has no path filter,
#      so its run must appear; the list must then hold still for a minute), waits for each to finish, and
#      looks again for runs that started late;
#   5. exits 0 only if every run succeeded. Exit 2: a run did not succeed; fix it before pushing anything
#      else. Exit 3: GitHub's result is NOT known (no run appeared, or `gh` could not be read); look at the
#      Actions page before pushing again. It never reports green on a result it could not read.
set -eu
[ $# -ge 1 ] || { echo "usage: sh .github/scripts/push_main.sh <commit> [remote]"; exit 1; }
TIP=$(git rev-parse "$1^{commit}")
REMOTE=${2:-neworigin}
ROOT=$(git worktree list --porcelain | sed -n '1s/^worktree //p')
HERE=$(git rev-parse --show-toplevel)
[ "$HERE" != "$ROOT" ] || { echo "STOP: run this from a working copy, not from the root folder"; exit 1; }
[ "$(git rev-parse HEAD)" = "$TIP" ] || { echo "STOP: check out the commit you are pushing ($TIP) so the checks read it"; exit 1; }
[ -z "$(git status --porcelain --untracked-files=no)" ] || { echo "STOP: this working copy has uncommitted changes"; exit 1; }
URL=$(git remote get-url "$REMOTE")
REPO=$(printf '%s\n' "$URL" | sed -n -E 's#^.*github\.com[:/]([^/]+/[^/]+)$#\1#p' | sed -E 's#\.git$##')
# For this script's own tests only (test_push_main.py): a scratch remote is not on GitHub.
REPO=${OBELISK_PUSH_TEST_REPO:-$REPO}
POLL=${OBELISK_PUSH_TEST_POLL_SECONDS:-15}
[ -n "$REPO" ] || { echo "STOP: $REMOTE ($URL) is not a GitHub repository this script can read"; exit 1; }
command -v gh >/dev/null 2>&1 || { echo "STOP: gh is not installed, so GitHub's result could not be read after the push"; exit 1; }
gh run list -R "$REPO" --limit 1 --json databaseId >/dev/null 2>&1 || { echo "STOP: gh cannot read $REPO (not logged in, or no network), so GitHub's result could not be read after the push"; exit 1; }
git fetch --quiet "$REMOTE" main
R=$(git rev-parse "refs/remotes/$REMOTE/main")
L=$(git rev-parse refs/heads/main)
[ "$R" = "$L" ] || { echo "STOP: $REMOTE/main ($R) differs from local main ($L)"; exit 1; }
git merge-base --is-ancestor "$L" "$TIP" || { echo "STOP: $TIP is not a fast-forward of main"; exit 1; }

echo "local checks on $(git rev-parse --short "$TIP"): make check"
( cd "$HERE" && make check >/dev/null 2>&1 ) || { echo "STOP: make check failed on this commit (run it to see why)"; exit 1; }
echo "local checks: check_all.py"
( cd "$HERE" && python3 .github/scripts/check_all.py >/dev/null 2>&1 ) || { echo "STOP: check_all.py did not exit 0 on this commit (run it to see why)"; exit 1; }
python3 "$HERE/.github/scripts/check_ci_parity.py" "$HERE" --remote "$REMOTE" || { echo "STOP: GitHub would fail this push (see above)"; exit 1; }
[ -z "$(git status --porcelain --untracked-files=no)" ] || { echo "STOP: the checks changed tracked files; commit or discard, then start again"; exit 1; }

git push "$REMOTE" "$TIP:refs/heads/main"
if [ "$(git -C "$ROOT" symbolic-ref -q HEAD || true)" = "refs/heads/main" ]; then
  if [ -z "$(git -C "$ROOT" status --porcelain --untracked-files=no)" ]; then
    git -C "$ROOT" merge --ff-only -q "$TIP"
  else
    echo "NOTE: pushed, but the root folder has changed tracked files, so its main was not moved; fix that by hand"
  fi
else
  git update-ref refs/heads/main "$TIP" "$L"
fi
echo "pushed: $REMOTE/main is $(git rev-parse --short "$TIP")"

# The runs GitHub has for this commit, one per line: id, status, conclusion, workflow name.
runs() { gh run list -R "$REPO" --commit "$TIP" --limit 50 --json databaseId,status,conclusion,workflowName --jq '.[] | "\(.databaseId)\t\(.status)\t\(.conclusion)\t\(.workflowName)"'; }
unknown() { echo "STOP: GitHub's result for $TIP is NOT known: $1. Look at https://github.com/$REPO/actions before pushing again."; exit 3; }

echo "waiting for GitHub to start its runs ..."
polls=0; errors=0; steady=0; last=""
while :; do
  if now=$(runs 2>/dev/null); then errors=0; else errors=$((errors + 1)); now=""; fi
  [ "$errors" -lt 5 ] || unknown "gh could not read the runs five times in a row"
  ids=$(printf '%s\n' "$now" | cut -f1 | sort | tr '\n' ' ')
  if printf '%s\n' "$now" | cut -f4 | grep -qx "Architecture checks"; then
    if [ "$ids" = "$last" ]; then steady=$((steady + 1)); else steady=0; fi
    [ "$steady" -lt 4 ] || break
  fi
  last=$ids
  polls=$((polls + 1))
  [ "$polls" -lt 40 ] || unknown "the Architecture run, which every push to main starts, did not appear within ten minutes"
  sleep "$POLL"
done

seen=""
while :; do
  fresh=0
  for id in $(runs | cut -f1); do
    case " $seen " in *" $id "*) continue ;; esac
    seen="$seen $id"; fresh=1
    gh run watch "$id" -R "$REPO" --exit-status >/dev/null 2>&1 || true
  done
  [ "$fresh" -eq 1 ] || break
done

final=$(runs) || unknown "gh could not read the runs after waiting"
bad=0
printf '%s\n' "$final" | while IFS="$(printf '\t')" read -r id status conclusion name; do
  echo "  $name: $status / $conclusion  https://github.com/$REPO/actions/runs/$id"
done
printf '%s\n' "$final" | cut -f2,3 | grep -qvx "completed$(printf '\t')success" && bad=1
[ "$bad" -eq 0 ] || { echo "STOP: GitHub is not green for $TIP. Fix it before pushing anything else (gh run view <id> -R $REPO --log-failed)."; exit 2; }
echo "GitHub is green for $(git rev-parse --short "$TIP"): every run above succeeded."
