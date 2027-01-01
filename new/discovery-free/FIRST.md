# Change the product basis before repricing

The [old 184](../discovery-speed/PRUNE.md) is the unsplit precursor of the 185-product family. The [split](../discovery-speed/SPEND.md) trades one extra product for cheaper affine wiring. Return to the unsplit product set and apply the [transposed optimizer](../discovery-care/DUAL.md) directly to it. This changes the product basis compared with 185. It retains the old restoration sites. This first experiment does not by itself remove any guard site.

| Seed | Products | XORs | Search wall s |
|---:|---:|---:|---:|
| 1 | 184 | 1019 | 40.469 |
| 3 | 184 | 1033 | 39.820 |
| 7 | 184 | 1019 | 39.745 |

[First program](trials/d1/net.json) · [Trajectory](trials/d1/trace.json) · [Second tied program](trials/d7/net.json)

Three concurrent processes from 1224 XORs, each including serialization and truth validation. The 205-XOR saving leaves a 21-XOR premium over [185 / 998](../discovery-care/THOUSAND.md). The separate [checker](../discovery-care/certify.py) proves the product correspondence to 184 and tests all 524288 answer bits for each plan. Its wall time was 0.394 s. Preparing dual and the exploratory forward editor in parallel took 3.485 and 3.225 s respectively. [Timing wrapper](charge.py) records elapsed and child CPU seconds, peak child RSS in KiB and exit status per invocation in trials/*.json. This price excludes initial synthesis and historical exploration.

From new/discovery-free, g++ 14.2.0 and CPython 3.12.14, exit 0.

```bash
export PYTHONPATH=../discovery-care:../discovery-speed:../discovery-compact
d=$(mktemp -d)
F=../discovery-marker/machine/raw.bin
G=../discovery-speed/derive/min.json
g++ -std=c++20 -O3 ../discovery-care/dual.cpp -o "$d/dual"
for i in 1 3 7; do
  OUT="$d/d$i" python3 -B ../discovery-care/edit.py "$G" "$F" "$d/dual" "$i" 36000
  diff -qr trials/d$i "$d/d$i"
done
OUT="$d" python3 -B ../discovery-care/certify.py "$G" "$F" "$d"/d{1,3,7}
```
