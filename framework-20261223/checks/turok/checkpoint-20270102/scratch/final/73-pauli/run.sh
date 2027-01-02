#!/bin/sh
# Replays the Lean check of Pauli.lean (needs Converse.lean beside it): elaboration with #print axioms, leanchecker,
# and nanoda on an export.  Needs the Lean binary and a Mathlib build (paths in lean_env.sh).
cd "$(dirname "$0")"; . ./lean_env.sh; export LEAN_PATH=$LEAN_PATH:$PWD PATH=$LEANBIN:$PATH
lean -o Converse.olean -i Converse.ilean Converse.lean > /dev/null 2>&1; echo "Converse exit $?"
lean Pauli.lean > Pauli.log 2>&1; echo "lean exit $?"
lean -o Pauli.olean Pauli.lean >/dev/null 2>&1 && (leanchecker Pauli; echo "leanchecker exit $?") > leanchecker.log 2>&1
leanexport Pauli -- Pauli.pauli_hyps Pauli.pairfold6 Pauli.pairfold8 > ts.export
sed "s#\"export_file_path\":\"[^\"]*\"#\"export_file_path\":\"$PWD/ts.export\"#" nanoda.json > nanoda.run.json
(nanoda_bin nanoda.run.json; echo "nanoda exit $?") > nanoda.log 2>&1
rm -f ts.export nanoda.run.json *.olean *.ilean
tail -8 Pauli.log; cat leanchecker.log; tail -2 nanoda.log
