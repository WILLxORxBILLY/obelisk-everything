set -eu
: "${B:?Set B as described in ../REPLAY.md}"
lean --version
lean -DwarningAsError=true Barrier.lean
lean -DwarningAsError=true Square.lean
lean -DwarningAsError=true Grades.lean
python3 --version
python3 -B Witness.py
python3 -B Profile.py
python3 -B Actors.py
python3 -B ../occurrence/cases.py "$(mktemp -d)"
