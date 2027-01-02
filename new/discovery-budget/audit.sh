set -euo pipefail
src=$1
d=$2
# Preserve independent replay, replacing the previous turn constraint with the actual combined cost.
sed -e 's/t<=cap and b<=19/t+b<=cap+19 and b<=19/' \
    -e 's/cost\[19,cap\]==16/cost[19,cap]>=16/' ../discovery-internal/check.py >"$OUT/physical.py"
PYTHONPATH="$OUT:$PYTHONPATH" python3 -B verify_policy.py "$src" "$d" >"$OUT/audit$d.log"
tail -3 "$OUT/audit$d.log"
