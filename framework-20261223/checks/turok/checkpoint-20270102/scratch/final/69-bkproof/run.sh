#!/bin/sh
# Replays the Lean check of TwistSign.lean: elaboration with #print axioms, leanchecker, and nanoda on an export.
# Needs the Lean 4.36 binary and a Mathlib build (paths in lean_env.sh).
cd "$(dirname "$0")"; . ./lean_env.sh; export LEAN_PATH=$LEAN_PATH:$PWD PATH=$LEANBIN:$PATH
lean TwistSign.lean > TwistSign.log 2>&1; echo "lean exit $?"
lean -o TwistSign.olean TwistSign.lean >/dev/null 2>&1 && (leanchecker TwistSign; echo "leanchecker exit $?") > leanchecker.log 2>&1
leanexport TwistSign -- TwistSign.twist0110 TwistSign.twist1001 TwistSign.zsum_twist > ts.export
sed "s#\"export_file_path\":\"[^\"]*\"#\"export_file_path\":\"$PWD/ts.export\"#" nanoda.json > nanoda.run.json
(nanoda_bin nanoda.run.json; echo "nanoda exit $?") > nanoda.log 2>&1; rm -f ts.export nanoda.run.json TwistSign.olean TwistSign.ilean
tail -3 TwistSign.log; cat leanchecker.log; tail -2 nanoda.log
