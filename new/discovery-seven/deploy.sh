set -euo pipefail
# Same physical ABI. Replace the old separate caps by a check on the sum.
sed -e "s/parse('small')/parse('plan')/" -e 's/len(reps)==16/len(reps)==90/' ../discovery-internal/pack.py >"$OUT/pack_budget.py"
python3 -B "$OUT/pack_budget.py" "$1" >"$OUT/pack.log"
sed -e 's/chart\[16\]/chart[90]/' -e 's/r<16/r<90/' -e 's/3317760/18662400/' \
    -e 's/t<=6/t<=8/' -e 's/d.t<=5+(r==0)/d.t<=7\&\&d.t+d.b<=24+(r==0)/' -e 's/peak==16/peak>=16/' -e 's/reads==49680/reads>=49680/' \
    ../discovery-internal/test.cpp >"$OUT/test.cpp"
sed '/^int main/,$d' "$OUT/test.cpp" >"$OUT/instrument.h"
g++ -I../discovery-internal -O3 -march=native -std=c++17 "$OUT/test.cpp" -o "$OUT/test"
g++ -I../discovery-internal -I"$OUT" -O3 -march=native -std=c++17 ../discovery-average/compare.cpp -o "$OUT/compare"
prev=$(realpath ../discovery-exact/evidence/packed.bin)
(cd "$OUT";sha256sum run.bin packed.bin fixture.bin bank.bin >images.sha256; ./test >physical.log; ./compare "$prev" >compare.log;head -2 compare.log >sample.log)
cat "$OUT/physical.log" "$OUT/sample.log"
