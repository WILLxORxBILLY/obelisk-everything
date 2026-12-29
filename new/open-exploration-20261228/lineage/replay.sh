set -eu
: "${B:?Build obelisk-lang per ../REPLAY.md}"
work="$(mktemp -d)"
export LEAN_PATH="$work"
lean --version
lean -DwarningAsError=true Interface.lean
python3 --version
python3 -B TypeCheck.py "$work"
python3 -B ../occurrence/cases.py "$work"
