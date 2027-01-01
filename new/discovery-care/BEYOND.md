# The previous binary XOR target is crossed

[Winning Boolean program](beyond/3/net.json) · [Plan](beyond/3/plan) · [Trajectory](beyond/3/trace.json) · [Method](FIRST.md)

**185 products, 1048 binary XORs** on the original packed relation. This is 53 products and 12 XORs below the published [238 / 1060 program](../discovery-compact/shared/net.json). All products are preserved as formal operands up to order and commutation. This result concerns the gate count. The linear changes may disappear entirely into the matrix compiler.

| Seed | Rounds | Products | XORs | Wall s | User s | System s |
|---|---:|---:|---:|---:|---:|---:|
| 3 | 42000 | 185 | 1048 | 41.044 | 40.500 | 0.054 |
| 5 | 42000 | 185 | 1082 | 42.107 | 41.529 | 0.033 |
| 6 | 42000 | 185 | 1082 | 42.364 | 41.339 | 0.286 |
| 7 | 42000 | 185 | 1074 | 41.617 | 41.083 | 0.029 |

These four jobs ran concurrently. Time includes loading the 1194-XOR program, editing, emission and truth verification. The symbolic product check was separate. The two tied runs are identified by the trace counters 68154 and 73384 respectively. Earlier search, compiling the editor and preparing the original program are additional costs. Seed 3 first goes below 1060 on zero-based round 10383 and reaches 1048 on round 27211. The seeds and duration were chosen after the first trials. The earlier comparator can be optimized too.

```bash
export PYTHONPATH=../discovery-speed:../discovery-compact
tmp=$(mktemp -d)
g++ -std=c++20 -O3 edit.cpp -o "$tmp/edit"
for seed in 3 5 6 7; do
  OUT="$tmp/$seed" python3 -B edit.py ../discovery-speed/audit/net.json ../discovery-marker/machine/raw.bin "$tmp/edit" "$seed" 42000
done
OUT="$tmp" python3 -B certify.py ../discovery-speed/audit/net.json ../discovery-marker/machine/raw.bin "$tmp"/{3,5,6,7}
```

g++ 14.2.0, CPython 3.12.14. Verified all programs against all 8192 rows, exit 0.
