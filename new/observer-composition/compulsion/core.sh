#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
: "${B:?Set B to the absolute path of obelisk-lang}"
test -x "$B"
unset PYTHONOPTIMIZE
export PYTHONDONTWRITEBYTECODE=1
while IFS=$'\t' read -r f sha rev path; do
  copy(){ if [[ "$f" == *.gz ]];then gzip -dc "$f";else cat "$f";fi; }
  test "$(copy |sha256sum | cut -d' ' -f1)" = "$sha"
  if [[ "${CHECK_REFS:-0}" == 1 ]];then git show "$rev:$path"|cmp - <(copy);fi
done <pins.tsv
echo "d14cfa49eca1fa2b8a9ff0ec091dc47209546d7efc05539bf3016871259e3a89  peer/ctbllib.html"|sha256sum --check --quiet -
echo "Sources verified"
d=$(mktemp -d)
check(){
  local file=$1
  shift
  "$@" > "$d/out"
  cmp "$file" "$d/out"
  cat "$d/out"
}
(cd flow;check check.log python3 -B check.py)
(cd bypass;check audit.log python3 -I -B audit.py;check uniform.log python3 -I -B uniform.py)
(cd sign;check checks.log bash -ec 'python3 -B verify.py;python3 -B scan.py')
(cd formal;check verify.log bash verify.sh)
for p in roots return_group local obstructions joint emit trits;do
  name=${p/return_group/return}
  check "evidence/${name/emit/native}.log" python3 -B "$p.py"
done
echo 'Observer 50 formal, finite and native checks passed.'
