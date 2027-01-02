# One moving frame takes 12 turns to make 38 readings

For a fixed unknown among 4,320 signed states, let one original actor turn all ten readers at once. Retain any individual readings along the way. The entire schedule is fixed before observing answers. **Twelve turns suffice at the absolute minimum of 38 scalar readings. Eleven turns cannot succeed even with 39.** The [previous 55-turn optimum](../discovery-turns/README.md) charges every reading for a separate route from the initial frame. Sharing the motion saves 43 charged turns under the new convention.

[Eight executable schedules](deployment/plans.json) · [Signed slot instructions](EXECUTION.md) · [All 50 shortest word and panel pairs](deployment/open50.json) · [Costs and handoff](REPEAT.md) · [Vector figure](plate.svg)

| Required final configuration | All nondominated (turns, readings) | Witness at 38 reads |
|---|---|---|
| [Any](WALK.md) | (9, 40), **(12, 38)** | `310514350562` |
| [Same set of grades](HOME.md) | (12, 40), (14, 39), **(15, 38)** | `324142504010534` |
| [Every signed reader in its own slot](SIGNED.md) | (12, 48), (14, 40), **(18, 38)** | `667473070174606013` |

Read the word left to right. Digit j acts by grade 2^j on the frame. The highlighted cells below are the only measurements to take in the open 38-reading plan. The 50 optimal open pairs use 22 different panels. They count distinct programs and grade sets, ignoring alternative times to sample an already visited grade.

![Step curves for the three budgets, separate-start comparison and the selected 38 signed cells in one optimal walk](plate.png)

## Why the lower bounds work

1. [Reconstruct the bank](../discovery-37/AUDIT.md) from ten historical cases using the [original register](../discovery-uniform/sources/Register.md). Other combines grades. Comparison determines when a charged actor changes a reader. Ordered crossings track signs. The force test fails exactly when two distinct required answers survive the same observations.
2. [Track the missing distinctions](WALK.md) through 12,096 reachable reader sets. All 4,050 differences must be hit. At eight turns even keeping every reading fails. At nine to eleven turns, minimum repair over every successful route requires at least 40 readings. An [independent enumeration](RECHECK.md) agrees on every successful word through eleven turns. At twelve turns a 38-reading witness meets the [unconditional fixed-panel bound](../discovery-37/EXCLUSION.md). The [panel classification](../discovery-turns/FACTORS.md) lets us list every minimizer at that length.
3. To require return, match outward and reversed histories at their common endpoint. Retain the exposed grades on **both** halves. Enforcing exact signed return further requires inverse sign tracking and allows a two-turn correction that is invisible on grades. The [signed search](SIGNED.md) includes even turns that leave the unordered set unchanged.
4. [Native controls and Lean](EXECUTION.md) check motion, signed observation sufficiency, deletions and general proof steps. Exhaustive counts and minimum repair are executable proofs outside Lean. The walk contract, stable object, prices, search order and accelerations are supplied. The original rules alone do not choose them.

**Keep the object fixed.** If the unknown and the readers move together, covariance preserves just 101 distinguishable classes forever. If only the object moves, the pullback order changes. Neither experiment is the one priced here.

## Replay from a checkout with history

Tested on Linux x86-64 with CPython 3.12.14 (assertions enabled), GCC/G++ 14.2 with OpenMP, GNU tools and Lean 4.15.0. The historical build also uses Cargo and Swift. Skip the build if OBL already points to the verified original binary.

```bash
git fetch origin 1f86809486d83a35fc0c2828353fcb285ba6edd9
cd new/discovery-walk
build=$(mktemp -d)/build
bash ../force-discovery/build.sh "$build"
export OBL="$build/engine/w/fundamental/rust/target/release/obelisk-lang"
bash verify.sh
python3 -B bill.py | diff -u bill.json -
```

[verify.sh](verify.sh) checks the manifest before and after replay. It reruns the original 2,426 judgments with the [compatibility pass](../discovery-recursion/replay_port.py) that separates models and left-associates long products, compares all 583,200 coefficients, regenerates the panel factors and reruns the walk proofs, Lean and native schedules. The previous global 38 lower bound and panel classification are imported results. See their linked directories for separate replays. Historical timings are measurements.

For a byte comparison of the illustration use Matplotlib 3.10.8 and DejaVu Sans in the same environment.

```bash
p=$(mktemp -d)
OUT="$p" python3 -B plot.py
cmp plate.png "$p/plate.png"
cmp plate.svg "$p/plate.svg"
```
