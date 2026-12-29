set -eu
lean --version
lean -DwarningAsError=true Boundary.lean
: "${B:?Set B per ../REPLAY.md}"
python3 --version
python3 -B Completion.py
python3 -B ../occurrence/cases.py "$(mktemp -d)"
