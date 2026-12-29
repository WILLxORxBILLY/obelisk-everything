set -eu
: "${B:?Set B to the evaluator described in ../REPLAY.md}"
lean --version
python3 --version
export LEAN_PATH="$(mktemp -d)"
(cd ../preserve && lean -o "$LEAN_PATH/Return.olean" Return.lean)
lean Budget.lean
lean Motion.lean
lean Crossing.lean
python3 -B Crossing.py
python3 -B Delay.py
python3 -B Motion.py
python3 -B Signed.py
python3 -B ../occurrence/cases.py "$(mktemp -d)"
