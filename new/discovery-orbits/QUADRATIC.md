# Quadratic expenditure audit

[Theorem and Lean replay](THEOREM.md) · [Native fixtures and traces](quadratic/) · [Algorithm](quadratic.py) · [Vector figure](quadratic/planes.svg)

![Optimal expenditure orbits and measured classification times](quadratic/planes.png)

Each case is a possible first purchase, modulo affine correction. There is no supplied optimal gate. For every plane, compute two directed cross-parities from its basis with native change and other. Independently obtain a gain label from the residual polar rank. All representatives with equal directed readings agree on the label. On the resulting four profiles, native covers refutes each single reading, native derive learns a rule, and its returned expression is evaluated back on every choice. Native force reports ambiguity before repair. The answer is their XOR. The two directed readings depend on the supplied frame, but their XOR and the output orbit do not.

| m | Isotropic | Optimal | Fixed-width bits | Plane transports | Residual rank / direct pairing, ms per bank |
|---|---:|---:|---:|---:|---:|
| 2 | 15 | 20 | 5 | 525 | 0.0430 / 0.0040 |
| 3 | 315 | 336 | 9 | 41,013 | 1.179 / 0.0703 |
| 4 | 5,355 | 5,440 | 13 | 2,752,725 | 28.189 / 1.261 |

Every nonzero symplectic transvection moves the plane bank by a permutation preserving membership. The test also checks the required affine correction on every cube point, that every plane moves under some generator, and that the generated graph has exactly two components. The code uses the canonical block form, whose inverse equals itself. Transport a general polar matrix and use its inverse on covectors as in the theorem.

Swift finite minimum repair receives constant records, distinct choice targets and binary label probes. For 5,440 choices the native 512-row and 12-probe limits require two stages. The high alphabet has 22 blocks (5 bits), full blocks have 256 labels (8 bits) and the 64-label tail needs 6. The worst case of 13 meets the general cardinality lower bound. This is an explicit anchor task. The theorem does not charge a decision maker 13 bits for using a supplied frame.

## Costs and replay

[Raw timings](quadratic/timing.json) separate list creation, native calls plus rank labels, label repair, transvection audit and 11 alternating comparisons on an already generated plane bank. On m=4 the first four cost 2.26, 443.09, 1.94 and 1,521.01 ms. Against recomputing every residual rank, the direct test saves about 26.93 ms per bank. Charging all four setup stages gives roughly 74 repeated banks to amortize the audit. This is a same-operation comparison against rank testing. It is not a speedup over a pivoted decomposition if only one operation is requested. Repeated identical banks can also be cached. The implicit predicate avoids materializing a bank entirely.

With the pinned executables from the [archive build](../discovery-archive/README.md), run from this directory on Linux with CPython 3.12.14.

```bash
export CORE="$build/finite" OBL="$build/engine/w/fundamental/rust/target/release/obelisk-lang"
out=$(mktemp -d)
OUT="$out" python3 -B quadratic.py
for f in quadratic/*; do
  case "$f" in *.png|*.svg|*/timing.json) continue;; esac
  cmp "$f" "$out/${f##*/}"
done
MPLBACKEND=Agg python3 -B polar_plot.py
```

The last command regenerates the figure from the recorded trials with Matplotlib 3.10.8. The full run and independent repeated process exited 0. The runtime includes the repository's v8 stand-in for Space and receipts. The measured fractions are finite observations.
