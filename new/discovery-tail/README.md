# The eighth turn has a forced frequency

**7.648065145264912 per million warm trials** is both the minimum and maximum at the exact movement optimum. The existing paid witness already attains it. No tie-breaking strategy can make the eighth turn rarer while preserving that mean.

[Exact fractions](evidence/law.json) · [Counting theorem](LAW.md) · [Obelisk and Lean](KERNEL.md) · [Return times](RETURN.md) · [Resource ledger](COST.md) · [Handoff](HANDOFF.md)

![Sources, conditional frequencies and certified return quantiles](plate.png)

Keep the [original contract](../discovery-exact/THEOREM.md). One stable signed object is drawn independently and uniformly from 4,320 states per trial. Identify it exactly with ten moving readers and eight original actors. The frame persists, and handoffs count. Allow 25 operations at cold start and 24 thereafter, including all readings and turns. No reading order, turn ceiling or particular optimizer is required. The exact mean is [the first rational here](../discovery-exact/evidence/final.cost), about 2.8913224024 turns.

| Recurrent entry | Eighth-turn probability there | Exit after eight | Events per million warm trials |
|---|---:|---:|---:|
| 759 | 2/270 | 599 | 2.8817 |
| 2936 | 1/270 | 195 | 4.7663 |
| Other 86 | 0 | — | 0 |

With π the [forced stationary occupation](../discovery-exact/GLOBAL.md), the exact answer is **(2π₇₅₉ + π₂₉₃₆)/270**. The previous peak argument only showed the existence of an eight-turn input. This pass counts every price-preserving alternative. The entire stationary process of durations and handoff types is fixed. See [the precise meaning of frequency](FREQUENCY.md).

## Reproduce

Use a checkout with the pinned history and the [same toolchain](../discovery-exact/README.md) as the parent result. GCC 14, GMP C++ headers, CPython 3.12, NumPy and Lean 4.15.0 are needed. Swift and Cargo build the historical finite core and language engine. Use an existing build if available. From this directory run

```bash
git fetch origin 1f86809486d83a35fc0c2828353fcb285ba6edd9
build=$(mktemp -d)/build
bash ../force-discovery/build.sh "$build"
export OBL="$build/engine/w/fundamental/rust/target/release/obelisk-lang"
export CORE="$build/finite"
bash verify.sh
p=$(mktemp -d)
OUT="$p" python3 -B plot.py
cmp plate.png "$p/plate.png"
cmp plate.svg "$p/plate.svg"
```

The plotted files use Matplotlib 3.10.8 and DejaVu Sans. The replay checks the parent manifest and uses its exact optimal prices and occupation certificate. To reconstruct those prior results separately use [the parent instructions](../discovery-exact/README.md). With sufficient memory, `PARALLEL=1 bash verify.sh` runs the two searches together. Allow about 11 GiB free for this mode. The maximum individual search used about 4.63 GiB.

[Lean](evidence/Tail.lean) checks the supplied expression, its 1,134 equality choices, the stationary balance and exact event fraction with native_decide. The mathematical argument and C++ enumeration establish which choices belong in that expression. [Native Obelisk](transport.py) derives and applies the finite decoders that remove the selection bit after pairing. Sorting by outcome, the supplied physical contract and the stochastic objective are explicit mathematical and implementation choices.
