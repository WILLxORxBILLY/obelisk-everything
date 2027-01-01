# Test lower product counts and certify 181 / 989 natively

[Builder](lower.py) · [180 / 1042](low/min3/net.json) · [179 / 1101](low/small1/net.json)

The same 15-product decoder applies to [two other bases](../discovery-speed/BOUNDARY.md). Prune their parity vocabulary and replace the sparse decoder, preserving the mixed maps. Construction from those stored programs took 2.244 s. Run the four transposed trials concurrently with 64000 rounds each. Every output passes the separate symbolic product and full-response tests (0.579 s in total).

| Source | After pruning | After substitution | Seed | Final | Wall s | CPU s |
|---|---|---|---:|---|---:|---:|
| min | 183 / 1251 | 180 / 1261 | 1 | 180 / 1051 | 77.989 | 77.639 |
| min | 183 / 1251 | 180 / 1261 | 3 | 180 / 1042 | 78.521 | 78.214 |
| small | 182 / 1334 | 179 / 1344 | 1 | 179 / 1101 | 81.755 | 81.403 |
| small | 182 / 1334 | 179 / 1344 | 3 | 179 / 1103 | 83.941 | 83.556 |

These alternatives pay more for parity. The [181 / 989](REFIT.md) construction remains the primary experiment with all six products changed.

## Native verification

[Driver](verify_native.py) · [Whole circuit](native/Whole.obl) · [Guard choices](native/Repair.obl) · [Swift receipt](native/repair.json) · [All transports](native/transports.json)

The Rust engine proves 64 force judgments over the entire 8192-row truth table. A separate pass checks every output in 128 transported presentations, 67,108,864 bits. The [transport driver](present.py) carries forward the earlier verifier with its literal count 185 replaced by the supplied circuit count. [Status](native/status.json) records zero sufficient product operands. The executable check transports the circuit, without rediscovering it in every presentation.

For the [two exceptional keys](FREEDOM.md) use a pair of records per partner pin. A key separates its pair exactly when that pin is set in the key. The pinned Swift interface rejected a direct 21-probe frame and also the 18 nonempty probes. Remove dominated masks. Any omitted probe can be replaced by a maximal superset without losing a distinction. This preserves minimum size, though the count of solutions can change. Swift finds both maximal probes necessary. Exhaustion of the original pairs finds 11 minima. Rust refutes each of the 21 singletons, and checks covers and derive for the selected pair. Native checking and transport took 6.096 wall seconds.

Use [FIRST](FIRST.md) for the editor and the [pinned build](../discovery-speed/README.md#replay). Python 3.12.14, g++ 14.2.0, final exit 0.

```bash
OUT="$d/seeds" python3 -B lower.py
for n in min small; do
  for i in 1 3; do
    OUT="$d/$n$i" python3 -B ../discovery-care/edit.py "$d/seeds/$n.json" "$F" "$d/dual" "$i" 64000
    diff -qr "low/$n$i" "$d/$n$i"
  done
  OUT="$d" python3 -B ../discovery-care/certify.py "$d/seeds/$n.json" "$F" "$d/$n"{1,3}
done
export CORE="$build/finite" OBL="$build/engine/w/fundamental/rust/target/release/obelisk-lang"
OUT="$d/native" python3 -B verify_native.py re/net.json
diff -qr native "$d/native"
```
