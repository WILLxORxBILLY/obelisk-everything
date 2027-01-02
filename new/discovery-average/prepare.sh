set -euo pipefail
OUT="$OUT/ports" python3 -B ../discovery-recursion/replay_port.py
cmp "$OUT/ports/port.json" ../discovery-recursion/state/port.json
src="$OUT/ports/LocalGeometry0.obl"
python3 -B ../discovery-37/roots.py "$src" |diff -u ../discovery-37/roots.log -
cmp "$OUT/routes.json" ../discovery-37/routes.json
python3 -B ../discovery-feedback/input.py "$src" >"$OUT/input"
(cd ../discovery-internal && bash census.sh && bash live.sh)
for a in census.log frames live.ids live.log;do cmp "$OUT/$a" "../discovery-internal/evidence/$a";done
