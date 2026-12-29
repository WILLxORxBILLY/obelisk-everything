set -eu
: "${B:?Set B to the evaluator from ../REPLAY.md}"
lean --version
lean -DwarningAsError=true Hexagon.lean
lean -DwarningAsError=true Fresh.lean
lean -DwarningAsError=true First.lean
python3 --version
python3 -B Hexagon.py
python3 -B Gamma.py
python3 -B Fresh.py
python3 -B First.py
python3 -B ../occurrence/cases.py "$(mktemp -d)"
