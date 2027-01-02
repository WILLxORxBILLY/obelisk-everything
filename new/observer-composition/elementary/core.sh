#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
: "${B:?Set B to the absolute path of obelisk-lang}"
test -x "$B"
unset PYTHONOPTIMIZE
export PYTHONDONTWRITEBYTECODE=1
while IFS=$'\t' read -r f sha rev path; do
  echo "$sha  $f"|sha256sum -c --quiet -
  if [[ "${CHECK_REFS:-0}" == 1 ]];then git show "$rev:$path"|cmp - "$f";fi
done <pins.tsv
echo "Sources verified"
d=$(mktemp -d)
check(){
  local file=$1
  shift
  "$@" > "$d/out"
  cmp "$file" "$d/out"
  cat "$d/out"
}
check evidence/lean.log bash lean.sh
check evidence/audit.log python3 -B proof.py
check evidence/native.log python3 -B emit.py
echo 'Observer 49 algebraic, finite and native checks passed.'
