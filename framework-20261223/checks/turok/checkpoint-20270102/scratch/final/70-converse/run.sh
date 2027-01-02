#!/bin/sh
# Replays the Lean check of Converse.lean: elaboration with #print axioms, leanchecker, and nanoda on an export.
# Needs the Lean 4.36 binary and a Mathlib build (paths in lean_env.sh).
cd "$(dirname "$0")"; . ./lean_env.sh; export LEAN_PATH=$LEAN_PATH:$PWD PATH=$LEANBIN:$PATH
lean Converse.lean > Converse.log 2>&1; echo "lean exit $?"
lean -o Converse.olean Converse.lean >/dev/null 2>&1 && (leanchecker Converse; echo "leanchecker exit $?") > leanchecker.log 2>&1
leanexport Converse -- Converse.center_scalar Converse.coeff_const Converse.converse > ts.export
sed "s#\"export_file_path\":\"[^\"]*\"#\"export_file_path\":\"$PWD/ts.export\"#" nanoda.json > nanoda.run.json
(nanoda_bin nanoda.run.json; echo "nanoda exit $?") > nanoda.log 2>&1; rm -f ts.export nanoda.run.json Converse.olean Converse.ilean
tail -3 Converse.log; cat leanchecker.log; tail -2 nanoda.log
