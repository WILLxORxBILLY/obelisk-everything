#!/usr/bin/env bash
# Independent remote inventory via a fresh Git database. No remote writes.
set -euo pipefail
cd "$(dirname "$0")/../.."
branch=research/integrative-20261229-d92abba
base=d92abba426b55635cc47e15e88d22c280556e9bf
test "$(git branch --show-current)" = "$branch"
test -z "$(git status --porcelain)"
dir=$(mktemp -d)
origin=$(git remote get-url origin)
git clone -q --bare --filter=blob:none --single-branch --branch "$branch" "$origin" "$dir/mirror.git"
remote=$(git ls-remote --heads origin "refs/heads/$branch" | cut -f1)
test "$remote" = "$(git rev-parse HEAD)"
test "$remote" = "$(git -C "$dir/mirror.git" rev-parse HEAD)"
git merge-base --is-ancestor "$base" HEAD
for commit in $(git rev-list --reverse "$base..HEAD"); do
  git ls-tree -rz "$commit" > "$dir/local"
  git -C "$dir/mirror.git" ls-tree -rz "$commit" > "$dir/remote"
  cmp "$dir/local" "$dir/remote"
  git diff --exit-code --quiet "$base" "$commit" -- . ':(exclude)new/integration'
  printf '%s  full entries %s  study entries %s\n' "$commit" "$(tr -cd '\000' < "$dir/remote" | wc -c)" "$(git ls-tree -r "$commit" new/integration | wc -l)"
done
echo 'PASS: advertised SHA, independent HEAD, every path, mode and object ID'
