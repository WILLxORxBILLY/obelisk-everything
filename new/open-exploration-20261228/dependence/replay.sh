set -eu
: "${B:?Set B to the evaluator from ../REPLAY.md}"
lean --version
python3 --version
lean Guards.lean
python3 -B Length.py
python3 -B Three.py
python3 -B Frames.py
python3 -B ../occurrence/cases.py "$(mktemp -d)"
