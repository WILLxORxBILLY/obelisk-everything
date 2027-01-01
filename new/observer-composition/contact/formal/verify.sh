#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
lean --version
result=$(lean -j2 -DwarningAsError=true Signed.lean)
printf '%s\n' "$result"
test "$(grep -c "^'Resident44[.]" <<< "$result")" = 45
if grep -Eq 'sorryAx|_native|implemented_by|ofReduceBool|trustCompiler' <<<"$result";then exit 1;fi
if grep -Eq 'native_decide|sorry|^axiom |^unsafe ' Signed.lean;then exit 1;fi
echo "45 signed-cover declarations checked."
