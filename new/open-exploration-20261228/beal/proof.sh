set -eu
cd "$(dirname "$0")"
lean -DwarningAsError=true Bounds.lean
python3 -B Budget.py
python3 -B Cross.py
python3 -B Windows.py
