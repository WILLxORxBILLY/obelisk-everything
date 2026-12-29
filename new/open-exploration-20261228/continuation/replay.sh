set -eu
: "${B:?Set B per ../REPLAY.md}"
lean --version
export LEAN_PATH="$(mktemp -d)"
lean -DwarningAsError=true -o "$LEAN_PATH/End.olean" End.lean
lean -DwarningAsError=true Monitor.lean
lean -DwarningAsError=true Now.lean
python3 --version
python3 -B Check.py
python3 -B Guards.py
python3 -B Cost.py
python3 -B Feedback.py
python3 -B ../occurrence/cases.py "$(mktemp -d)"
