set -euo pipefail
g++ -O3 -std=c++17 -march=native price.cpp -lgmpxx -lgmp -o "$OUT/price"
g++ -O3 -std=c++17 -march=native attain.cpp -lgmpxx -lgmp -o "$OUT/attain"
cd "$OUT"
./price live.ids greedy <input >myopic 2>greedy.log
./attain live.ids myopic greedy <input >greedy.txt 2>myopic.log
awk 'NR>1 && $2==0{print;exit 1}' myopic.log
tail -3 greedy.log
