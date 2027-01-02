#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
: "${B:?Set B to the absolute path to the release obelisk-lang evaluator.}"
test -x "$B"
unset PYTHONOPTIMIZE
export PYTHONDONTWRITEBYTECODE=1
d=$(mktemp -d)
while IFS=$'\t' read -r file sha commit path; do
    echo "$sha  $file"|sha256sum --quiet -c -
    if [[ "${CHECK_REFS:-0}" == 1 ]];then git show "$commit:$path"|cmp - "$file";fi
done <pins.tsv
echo 'Pinned texts verified.'
python3 --version
check(){
    local output=$1
    shift
    "$@" >"$d/out"
    cmp "$output" "$d/out"
    cat "$d/out"
}
check evidence/transition.log bash formal/verify.sh
check evidence/relay.log bash formal/relay.sh
g++ -Wall -Wextra -Werror -std=c++20 -O3 term.cpp -o "$d/term"
check evidence/term.log "$d/term"
check evidence/exit.log python3 -B exit_only.py
python3 -B internal.py
check pivot/verify.log python3 -I -B pivot/verify.py
check anonymous/evidence.log python3 -I -B anonymous/replay.py
check evidence/trace.log python3 -B stamp.py
check evidence/price.log python3 -B price.py
python3 -B machine.py
check evidence/native.log python3 -B native.py
check evidence/drive.log python3 -B drive.py
check evidence/pair.log python3 -B pair.py
echo 'Observer 48 formal, exact and native verification passed.'
