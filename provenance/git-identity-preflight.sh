#!/bin/sh
# Obelisk's owner-verified GitHub identity. No credentials, network calls, or history changes.
set -eu
expected_name='William Miller'
expected_email='301959737+WILLxORxBILLY@users.noreply.github.com'
fail() { printf '%s\n' "$1" >&2; exit 1; }
git rev-parse --is-inside-work-tree >/dev/null 2>&1 || fail 'Run inside the Obelisk clone.'
origin=$(git remote get-url origin 2>/dev/null | tr '[:upper:]' '[:lower:]')
case "$origin" in
  https://github.com/willxorxbilly/obelisk-everything|https://github.com/willxorxbilly/obelisk-everything.git|git@github.com:willxorxbilly/obelisk-everything|git@github.com:willxorxbilly/obelisk-everything.git|ssh://git@github.com/willxorxbilly/obelisk-everything|ssh://git@github.com/willxorxbilly/obelisk-everything.git) ;;
  *) fail 'Origin is not the expected repository; verify its owner before configuring identity.' ;;
esac
case "${1:-configure}" in
  configure)
    [ "$#" -le 1 ] || fail 'Usage: git-identity-preflight.sh [configure | check BASE]'
    git config --local --replace-all user.name "$expected_name"
    git config --local --replace-all user.email "$expected_email"
    git config --local --replace-all user.useConfigOnly true
    ;;
  check)
    [ "$#" -eq 2 ] || fail 'Usage: git-identity-preflight.sh check BASE'
    git merge-base --is-ancestor "$2" HEAD || fail 'BASE must be an ancestor of HEAD; verify the intended branch range.'
    ;;
  *) fail 'Usage: git-identity-preflight.sh [configure | check BASE]' ;;
esac
# git var sees worktree config and GIT_AUTHOR_EMAIL/GIT_COMMITTER_EMAIL overrides.
for var in GIT_AUTHOR_IDENT GIT_COMMITTER_IDENT; do
  ident=$(git var "$var") || fail 'Git identity could not be resolved.'
  case "$ident" in
    "$expected_name <$expected_email> "*) ;;
    *) fail 'Effective Git identity differs from the expected no-reply identity. Inspect worktree or environment overrides before committing.' ;;
  esac
done
if [ "${1:-configure}" = check ]; then
  # Restrict the checked range to new agent-authored commits. Do not rewrite historical authors.
  emails=$(git log --format='%ae%n%ce' "$2..HEAD")
  if ! printf '%s\n' "$emails" | awk -v email="$expected_email" 'NF && $0 != email {bad=1} END {exit bad}'; then
    fail 'At least one outgoing commit has a different author or committer email. Audit the unpublished range before pushing.'
  fi
fi
printf '%s\n' 'PASS: Obelisk Git author and committer use the verified no-reply identity.'
