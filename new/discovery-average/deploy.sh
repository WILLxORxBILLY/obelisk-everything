set -euo pipefail
# Reuse the signed compiler, changing only the policy input and template count.
sed -e "s/parse('small')/parse('opt')/" -e 's/len(reps)==16/len(reps)==36/' ../discovery-internal/pack.py >"$OUT/compile_stream.py"
python3 -B "$OUT/compile_stream.py" "$1" >"$OUT/pack.log"
sed -e 's/chart\[16\]/chart[36]/' -e 's/r<16/r<36/' -e 's/3317760/7464960/' ../discovery-internal/test.cpp >"$OUT/test.cpp"
g++ -I../discovery-internal -O3 -march=native -std=c++17 "$OUT/test.cpp" -o "$OUT/test"
(cd "$OUT"; sha256sum run.bin packed.bin fixture.bin bank.bin >images.sha256; ./test >physical.log; ./test bench >timing.log)
cat "$OUT/pack.log" "$OUT/physical.log" |cut -c1-128
