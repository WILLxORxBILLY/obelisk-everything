set -eu
: "${B:?Build obelisk-lang per ../REPLAY.md}"
lean --version
lean -DwarningAsError=true Start.lean
lean -DwarningAsError=true Counts.lean
python3 --version
python3 -B Counts.py
python3 -B ../occurrence/cases.py "$(mktemp -d)"
