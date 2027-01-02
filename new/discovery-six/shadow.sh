set -euo pipefail
# Seven turns but restrict exits to those surviving six. Keep the joint cap.
home=$PWD
mkdir -p "$OUT/bridge"
cp "$OUT"/{input,six.ids,initial} "$OUT/bridge/"
export OUT="$OUT/bridge"
sed 's/possible.ids/six.ids/' ../discovery-seven/policy.cpp >"$OUT/bridge.cpp"
g++ -I../discovery-seven -O3 -march=native -std=c++20 "$OUT/bridge.cpp" -lgmpxx -lgmp -o "$OUT/bridge"
(
 cd "$OUT"
 p=initial
 for i in 1 2 3 4 5;do
   ./bridge "$p" "i$i" <input >"i$i.txt" 2>"i$i.log"
   tail -2 "i$i.log"
   if cmp -s "$p" "i$i.cost";then cp "$p" seed;if [[ $i != 4 ]];then cp "i$i.txt" i4.txt;fi;exit 0;fi
   p=i$i.cost
 done
 exit 1
)
sed "s/len(maps)==267/len(maps)==252/" ../discovery-exact/repair.py >"$OUT/repair.py"
python3 -B "$OUT/repair.py" "$OUT/../ports/LocalGeometry0.obl" |tee "$OUT/native.log"
g++ -I../discovery-seven -O3 -march=native -std=c++20 -DCERT "$OUT/bridge.cpp" -lgmpxx -lgmp -o "$OUT/proof"
(cd "$OUT"; ./proof seed final probes <input >raw 2>proof.log;LC_ALL=C sort -n raw >plan.txt;cmp seed final.cost;tail -2 proof.log)
sed 's/t<=6/t<=7/;s|OUT/ports|OUT/../ports|' audit.sh >"$OUT/bridge.sh"
bash "$OUT/bridge.sh"
