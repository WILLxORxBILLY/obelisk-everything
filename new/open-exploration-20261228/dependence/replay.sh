set -eu
: "${B:?Set B to the evaluator from ../REPLAY.md}"
lean --version
export LEAN_PATH="$(mktemp -d)"
(cd ../preserve && lean -o "$LEAN_PATH/Return.olean" Return.lean)
lean -o "$LEAN_PATH/Context.olean" Context.lean
(cd ../capacity && lean -o "$LEAN_PATH/Crossing.olean" Crossing.lean)
lean Phases.lean
python3 --version
python3 -B Finite.py
python3 -B Phases.py
lean Guards.lean
python3 -B Length.py
python3 -B Three.py
python3 -B Frames.py
python3 -B ../occurrence/cases.py "$(mktemp -d)"
