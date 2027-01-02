# A sixth move beats 3.033081

**2.902100955 mean turns per object with a 24-operation warm cap.** The controller preserves the optimal 11.5 mean reads and worst-case bill of 24N + 1 from the historical cold start. It uses eight original actors and carries the ten signed readers without a reset. The sixth turn appears in **1.1263%** of warm trials and only with 12 to 18 reads.

The old [five-turn optimum](../discovery-average/THEOREM.md) is strictly beaten by a constructive witness. The new mean is within 0.034922 turns of a separate lower bound. The exact optimum under the shared budget remains open.

| Controller or bound | Mean turns | Warm handoff charts |
|---|---:|---:|
| Old optimum with at most five turns | 3.033081288 | 1,632 |
| [Six turns permitted, old exits retained](FIXED.md) | 3.006028550 | 1,632 |
| [Joint-budget controller](BREAK.md) | **2.902100955** | 3,528 |
| [Lower bound, no separate turn limit](BOUND.md) | 2.867179448 | 4,104 candidates |

The two new policies are witnesses. They use at most six warm turns, debiting the shared budget at every step. The lower bound applies even if one trades many more reads for moves. The instrument receives independent uniform states from the same historical signed bank and identifies one before accessing the next. Correctness and the operation cap hold on every input. All work to position the next frame is charged.

![Mean movement and heatmap of exact stationary reading and movement costs](plate.png)

[Vector plate](plate.svg) · [Interactive trace viewer](traces.html) · [Exact stationary masses](evidence/study.json) · [Execution and discovery costs](COST.md)

## Why the improvement is possible

The fixed five-turn deadline discards useful frames when even one continuation needs a sixth turn. A shared deadline allows that continuation if it has saved at least one read. The new [screen](SCREEN.md) retains 76 warm template types under this rule, up from 35. The [search](exchange.cpp) prices both immediate motion and the frame left to the next object.

The payoff reaches the whole stream. A sixth turn is rare, but permitting it changes the choices before the branch is known. The comparison with the old handoff family shows that even the permission alone is useful. The [native dispute audit](FORCE.md) distinguishes unresolved signs from required transfers. For example, starting at representative 32, states 4042 and 4238 agree on everything read and every available slot before the sixth turn. Download [traces.html](traces.html) and open it offline to inspect that pair and all 389 warm support occurrences taking a sixth turn.

## Use and reproduce

[Binary and interface](RUN.md) · [Proof boundary](CHECKS.md) · [Research handoff](HANDOFF.md) · [Manifest](SHA256SUMS)

Use a checkout with Git history, GNU tools, GCC 14 and libstdc++, GMP C++ headers, CPython 3.12 with assertions enabled, Lean 4.15.0, Swift, Cargo and Node. Allow memory for simultaneous pricing and certificate jobs. The separate figure script uses Matplotlib 3.10.8 with DejaVu Sans and NumPy. Reuse an existing pinned engine and Core if available.

```bash
git fetch origin 1f86809486d83a35fc0c2828353fcb285ba6edd9
cd new/discovery-budget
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

The replay derives both witnesses, checks the prior records, recomputes the lower comparison, verifies native and Lean receipts, rebuilds the physical image and exercises the offline viewer controls. New timing samples stay in the printed output directory. No physical instrument timing is assumed.
