set -eu
lean --version
export LEAN_PATH="$(mktemp -d)"
lean -DwarningAsError=true -o "$LEAN_PATH/Boundary.olean" Boundary.lean
lean -DwarningAsError=true Units.lean
: "${B:?Set B per ../REPLAY.md}"
python3 --version
python3 -B Completion.py
python3 -B ../occurrence/cases.py "$(mktemp -d)"
python3 -B Verify.py
python3 -B Hazards.py
python3 -B Observations.py
python3 -B Lattice.py
