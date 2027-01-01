# Below a thousand binary XORs

[185 and 998](finals/ext3/net.json) · [238 and 877](finals/comp3/net.json) · [Product proof checker](certify.py)

The [transposed editor](DUAL.md) first gets below 1000 XORs on zero-based round 34667 and reaches 998 at 35761. This is 196 fewer than 1194 and 1237 fewer than the original 2235. The ten-pin program uses the same 185 products. The other program also improves, reaching 877 XORs for 238 products. The repriced pair crosses at a product cost of **121/53** times a binary XOR in an additive model. At equal gate cost 238 wins. Scalar and SIMD execution require measurement.

| Input | Seed | Output | Wall s | CPU user s | CPU system s |
|---|---:|---|---:|---:|---:|
| 185 / 1048 | 1 | 185 / 1001 | 48.694 | 47.921 | 0.071 |
| 185 / 1048 | 3 | 185 / 998 | 50.209 | 49.521 | 0.079 |
| 238 / 976 | 1 | 238 / 884 | 48.591 | 47.954 | 0.032 |
| 238 / 976 | 3 | 238 / 877 | 46.257 | 45.370 | 0.099 |

Four simultaneous processes, 42000 rounds each. Timings include Python loading, editing, emission and exhaustive response testing. The separate symbolic check verifies the original product sets of both programs and every output form. The search lengths are experimental choices. These are measured constructions, without any assertion of minimum size.

```bash
export PYTHONPATH=../discovery-speed:../discovery-compact
tmp=$(mktemp -d)
g++ -std=c++20 -O3 dual.cpp -o "$tmp/dual"
for i in 1 3; do
  OUT="$tmp/ext$i" python3 -B edit.py beyond/3/net.json ../discovery-marker/machine/raw.bin "$tmp/dual" "$i" 42000
  OUT="$tmp/comp$i" python3 -B edit.py reference/7/net.json ../discovery-marker/machine/raw.bin "$tmp/dual" "$i" 42000
done
diff -r finals "$tmp" -x dual
OUT="$tmp" python3 -B certify.py ../discovery-speed/audit/net.json ../discovery-marker/machine/raw.bin "$tmp"/ext{1,3}
OUT="$tmp" python3 -B certify.py ../discovery-compact/shared/net.json ../discovery-marker/machine/raw.bin "$tmp"/comp{1,3}
```

g++ 14.2.0 and Python 3.12.14, edit and verification exit 0.
