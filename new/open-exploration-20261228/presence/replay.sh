set -eu
: "${B:?Use the evaluator in ../REPLAY.md}"
export LEAN_PATH="$(mktemp -d)"
lean --version
(cd ../events && lean -DwarningAsError=true -o "$LEAN_PATH/Birth.olean" Birth.lean)
lean -DwarningAsError=true Seeds.lean
lean -DwarningAsError=true Witness.lean
python3 --version
python3 -B Seeds.py
python3 -B Space.py
python3 -B Witness.py
python3 -B Duration.py
python3 -B ../occurrence/cases.py "$(mktemp -d)"
