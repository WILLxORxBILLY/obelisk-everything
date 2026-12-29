set -eu
: "${B:?Build obelisk-lang per ../REPLAY.md}"
work="$(mktemp -d)"
export LEAN_PATH="$work"
lean --version
lean -DwarningAsError=true Interface.lean
(cd ../events && lean -DwarningAsError=true -o "$work/Birth.olean" Birth.lean)
lean -DwarningAsError=true Supply.lean
python3 --version
python3 -B TypeCheck.py "$work"
python3 -B Constraints.py
python3 -B Masks.py
python3 -B Rigid.py
python3 -B ../occurrence/cases.py "$work"
