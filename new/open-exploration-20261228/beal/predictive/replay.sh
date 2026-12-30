set -eu
cd "$(dirname "$0")"
lean -DwarningAsError=true Reversal.lean
python3 -B checks.py
