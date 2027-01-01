# Equal XOR count with one fewer product

[184 / 998](next/t1/net.json) · [Plan](next/t1/plan) · [Search trace](next/t1/trace.json) · [Starting programs](FIRST.md)

Restarting the two tied 1019 programs with the same seed gives different outcomes. The first reaches 998 after zero-based round 53541. The other reaches 1015. A forward control from 1224 reaches 1095. The original 185 / 998 point is strictly dominated on the two gate counts. This is a construction, with no CPU inference. The programs still use six guarded restorations.

| Start | Editor | Rounds | End | Wall s | CPU s |
|---|---|---:|---|---:|---:|
| d1 | dual | 54000 | 184 / 998 | 55.284 | 55.270 |
| d7 | dual | 54000 | 184 / 1015 | 55.071 | 54.999 |
| original 184 | forward | 38000 | 184 / 1095 | 36.007 | 35.988 |

Three concurrent jobs. The separate symbolic and exhaustive checks took 0.449 s. All values include Python startup. Use the environment and variables in [FIRST](FIRST.md) after its checks.

```bash
g++ -std=c++20 -O3 ../discovery-care/edit.cpp -o "$d/edit"
for i in 1 7; do
  OUT="$d/t$i" python3 -B ../discovery-care/edit.py "$d/d$i/net.json" "$F" "$d/dual" 3 54000
  diff -qr next/t$i "$d/t$i"
done
OUT="$d/f3" python3 -B ../discovery-care/edit.py "$G" "$F" "$d/edit" 3 38000
diff -qr next/f3 "$d/f3"
OUT="$d" python3 -B ../discovery-care/certify.py "$G" "$F" "$d"/{t1,t7,f3}
```

CPython 3.12.14, g++ 14.2.0. Exit 0.
