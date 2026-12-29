set -eu
: "${B:?Set B to the evaluator from ../REPLAY.md}"
lean --version
export LEAN_PATH="$(mktemp -d)"
lean -DwarningAsError=true -o "$LEAN_PATH/Price.olean" Price.lean
lean -DwarningAsError=true Path.lean
lean -DwarningAsError=true Half.lean
python3 --version
python3 -B Check.py
python3 -B ../occurrence/cases.py "$(mktemp -d)"
python3 -B Reciprocal.py
python3 -B Motion.py
