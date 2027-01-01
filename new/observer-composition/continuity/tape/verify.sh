#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE
export PYTHONDONTWRITEBYTECODE=1
test -x "${B:?Supply pinned interpreter}"
test "$B" != "-"
snap=$(sha256sum E.json U.json summary.json timelines.json native.json)
python3 -B census.py
axioms=$(lean -j2 -DwarningAsError=true Deletion.lean)
printf '%s\n' "$axioms"
test "$(grep -c "^'Paired[.]" <<< "$axioms")" = 7
if grep -Eq 'sorryAx|_native|implemented_by' <<<"$axioms";then exit 1;fi
python3 -B probe.py
sha256sum -c --quiet <<< "$snap"
