set -euo pipefail
python3 -B rigidity.py "$1" |tee "$OUT/rigid.log"
