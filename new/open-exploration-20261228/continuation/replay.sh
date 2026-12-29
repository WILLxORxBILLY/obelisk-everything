set -eu
: "${B:?Set B per ../REPLAY.md}"
lean --version
lean -DwarningAsError=true End.lean
python3 --version
python3 -B ../occurrence/cases.py "$(mktemp -d)"
