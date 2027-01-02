set -euo pipefail
src="$OUT/ports/LocalGeometry0.obl"
sed -e 's/t<=cap and b<=19/t<=7 and t+b<=cap+19/' \
    -e 's/cost\[19,cap\]==16/cost[19,cap]>=16/' \
    -e 's/==49680/>=49680/' ../discovery-internal/check.py >"$OUT/physical.py"
PYTHONPATH="$OUT:$PYTHONPATH" python3 -B ../discovery-exact/audit.py "$src" >"$OUT/signed.log"
tail -6 "$OUT/signed.log"
python3 -B ../discovery-exact/study.py >"$OUT/study.log"
cat "$OUT/study.log"
