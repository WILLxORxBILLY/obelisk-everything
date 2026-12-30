set -eu
cd "$(dirname "$0")"
lean -DwarningAsError=true Moments.lean
python3 -B Prime.py
python3 -B Decoder.py
