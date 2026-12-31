#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
(cd .. && python3 -I audit.py)
bash formal.sh
python3 -I stress.py | diff -u stress.json -
python3 -I orders.py | diff -u orders.json -
python3 -I ../06/orders.py | diff -u ../06/orders.json -
python3 -I native.py
bash quantum/replay.sh
python3 -I channels/verify.py
(
  cd sensors
  python3 -I sensor.py | diff -u controls.log -
  python3 -I certify.py | diff -u Six.lean -
  "$LEAN36" -DwarningAsError=true -DmaxHeartbeats=4000000 Six.lean | diff -u six.log -
  "$LEAN36" -DwarningAsError=true -DmaxHeartbeats=4000000 Wire.lean | diff -u wire.log -
  python3 -I native.py
  python3 -I plate.py
)
(cd quantum && python3 -I plate.py)
python3 -I plates.py
git diff --exit-code -- '*.svg' atlas.html
echo '07 full replay passed'
