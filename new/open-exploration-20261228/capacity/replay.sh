set -eu
: "${B:?Set B to the evaluator described in ../REPLAY.md}"
lean --version
python3 --version
lean Crossing.lean
python3 -B Crossing.py
python3 -B Signed.py
python3 -B ../occurrence/cases.py "$(mktemp -d)"
