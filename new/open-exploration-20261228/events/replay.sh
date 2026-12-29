set -eu
: "${B:?Build obelisk-lang per ../REPLAY.md}"
lean --version
lean -DwarningAsError=true Start.lean
python3 --version
python3 -B ../occurrence/cases.py "$(mktemp -d)"
