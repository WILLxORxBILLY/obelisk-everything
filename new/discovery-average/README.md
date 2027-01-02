# Planning ahead cuts mean movement by 36.81%

**3.0330812883001275… turns per object is the exact minimum long-run mean** for the original eight actors with the sustainable five-turn guarantee. This includes all repositioning. The old [perpetual controller](../discovery-internal/STREAM.md) needed 4.799682. Both keep the ten signed readers between objects, with one extra turn on the first object. The new controller simultaneously attains the minimum mean of 11.5 readings and the sharp worst guarantee of **24N + 1 operations**. The long-run mean total falls from 16.299682 to 14.533081 operations at equal prices.

The inputs are independent uniform members of the historical 4,320-state bank. Each stays fixed until identified, with no access to the next one before completion. The worst guarantee holds even for arbitrary inputs. The mean theorem requires the stated law and turn caps. Giving away every reading cannot lower the mean movement further under these caps.

[Proof](THEOREM.md) · [Exact fraction](evidence/prices) · [Forced expenditure](RIGID.md) · [Finite horizon](HORIZON.md) · [Native and Lean checks](CHECKS.md) · [Resource bill](COST.md)

![Mean movement, cost of planning ahead and the exact horizon policy switches](plate.png)

[Vector figure](plate.svg) · [Generator](plot.py) · [Switch table](evidence/switches)

## What the algorithm forces

Price the exit by what it makes possible on the next trial. The 1,632 sustainable starts reduce to 35 warm frame types. Rebuilding the geometry, solving the exact average-cost equations and requiring neighbor-charged readings gives the same value from below and above. The [paid policy](evidence/opt.txt) meets all 35 equations and the cold-start equation. The lower comparison allows sign steering, arbitrary memory and unlimited observations.

* **Immediate thrift has a strict cost.** Even the best policy minimizing each current trial uses 3.0379601011311737… turns. All 1,028 additional minimizing choices in the optimal flow check, including the cold start, have equal aggregate turn and exit counts. Every mean-optimal process spends above the local minimum on 22 types comprising 39.9361% of its limiting entry mass, apart from deviations of vanishing frequency.
* **One extra bit resolves an actual ambiguity.** At types 193 and 250 the same immediate minimum of 842 across 270 supports leads to optimal totals of 863 and 842. Given that minimum, the original Core repairs the spend decision with the parity of the fewest actors moving any reader. The Rust engine verifies the comparison terms, force collision, covers and derivation. [Source](native.py) · [Executable record](native/spend.json).
* **A sharp cutoff at 43.** If the final handoff must still permit indefinite continuation, a common optimal decision works for every remaining length from 43 onward. With 42 left, one warm type still forces a switch. The final 42 objects require only 212 additional witness trees. Two independent computations agree on all 1,925 warm values tested.

## Execute and reproduce

Load [packed.bin](evidence/packed.bin) with the unchanged [little-endian C++ dispatcher](../discovery-internal/dispatch.h) using the [historical slot and callback contract](../discovery-internal/README.md). Retain the 12-byte State between objects. The 984,280-byte image is for the perpetual mean. [countdown.py](countdown.py) is the finite-horizon reference, taking the remaining object count, move callback and read callback. It imports the historical bank via the paths and argument in [verify.sh](verify.sh).

Use a checkout with Git history, Python 3.12 with assertions, GCC 14 and libstdc++, GMP C++ development headers, GNU tools, Lean 4.15.0, Swift and Cargo. Skip the engine build if the pinned engine and finite Core are available. The figure uses Matplotlib 3.10.8, NumPy and DejaVu Sans.

```bash
git fetch origin 1f86809486d83a35fc0c2828353fcb285ba6edd9
cd new/discovery-average
build=$(mktemp -d)/build
bash ../force-discovery/build.sh "$build"
export OBL="$build/engine/w/fundamental/rust/target/release/obelisk-lang"
export CORE="$build/finite"
bash verify.sh
python3 -B compare_stats.py
p=$(mktemp -d)
OUT="$p" python3 -B plot.py
cmp plate.svg "$p/plate.svg"
cmp plate.png "$p/plate.png"
```

The script reproduces deterministic evidence and keeps new timings in its printed output directory. See [handoff](HANDOFF.md) for the supplied premises, prior art and open problem. This is an exact result for a finite instrument. The performance claim concerns physical operation counts. No hardware latency improvement has been established.
