set -eu
: "${B:?Build obelisk-lang per ../REPLAY.md}"
lean --version
lean -DwarningAsError=true Start.lean
lean -DwarningAsError=true Counts.lean
lean -DwarningAsError=true Birth.lean
lean -DwarningAsError=true Marks.lean
python3 --version
python3 -B Counts.py
python3 -B Birth.py
python3 -B Marks.py
python3 -B ../occurrence/cases.py "$(mktemp -d)"
