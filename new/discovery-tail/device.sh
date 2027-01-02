set -eu
cp ../discovery-exact/evidence/{plan.txt,packed.bin} "$OUT/"
python3 -B fixture.py "$OUT/ports/LocalGeometry0.obl"
sed -e '/^int main/,$d' -e 's/chart\[16\]/chart[90]/' -e 's/t<=6/t<=25/' ../discovery-internal/test.cpp > "$OUT/instrument.h"
g++ -O3 -std=c++20 -I"$OUT" -I../discovery-internal device.cpp -o "$OUT/device"
grep -v 'run.bin' ../discovery-exact/evidence/images.sha256 >"$OUT/device.sha256"
(cd "$OUT";sha256sum -c device.sha256;./device >device.log;cat device.log)
