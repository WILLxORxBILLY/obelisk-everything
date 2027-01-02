# The exact cost of eliminating seventh turns

**1,319.095291 additional turns per million warm trials** above the seven-turn optimum. The minimum mean is **2.89264566193559 turns**. The same controller attains **11.5 readings** and **14.39264566193559 total operations** on average. The objective is the long-run expected mean. The operation and movement ceilings hold on every input.

[Exact fractions](evidence/penalty.json) · [Proof](THEOREM.md) · [Excluded frames](BOUNDARY.md) · [Cost decomposition](PRICE.md) · [Packed controller](evidence/packed.bin) · [Discovery ledger](COST.md) · [Handoff](HANDOFF.md)

![Price decomposition and forced fourth movements](plate.png)

| Warm movement limit | Minimum mean turns | Additional turns per million relative to unrestricted |
|---|---:|---:|
| [Joint cap alone](../discovery-exact/THEOREM.md) | 2.891322402424 | 0 |
| [Seven](../discovery-seven/THEOREM.md) | 2.891326566645 | 4.164221 |
| [Six](THEOREM.md) | 2.892645661936 | 1,323.259512 |

Numbers displayed are rounded. The historical model is one fresh, stable, independent uniform signed object from 4,320 per trial. Identify it exactly. Keep the signed frame between objects. Each reading and joint actor movement costs one operation, including repositioning. The first trial has 25 units and every subsequent trial has 24. The new policy never reaches a seventh turn, even on the first trial.

## What changed

The previous controller has 59 seventh-turn leaves in 18 warm templates. All first hit on turn three. At six turns five of the 89 start types lose the ability to continue. [Minimal witnesses](evidence/cores.log) rule them out even with free observations after that third move. The other 84 types all survive actual payment, for 3,888 viable charts. The old [fixed reading screen](../discovery-budget/SCREEN.md) kept 3,528.

Optimizing again with **seven movements but only the 84 remaining destinations** isolates 71.27% of the increase. The resulting controller still takes a seventh turn on 311.15 trials per million. [Restricting the remaining movements](PRICE.md) accounts for the rest. Neither cost was estimated by counting rare events in a sample.

## Where Obelisk enters

[Recover the .obl models](../discovery-recursion/replay_port.py) and [reconstruct the signed bank](../discovery-37/roots.py) from the ten case witnesses. The eight comparison actors turn x into x XOR B(a,x)a. Charge, ordered sign transport and closure under otherness determine the signed trials. The [original engines](../force-discovery/build.sh) run minimum probe repair on each prefix. The probes drive construction. The language checks covers, refutes deletions, derives formulas and forces agreement via other and change. Repair runs again on feasible subdemands to find the smallest conflicts and [force checks](evidence/Next.obl) expose incompatible actions. The input law, operation convention, dynamic programming and representation of candidate probes are supplied mathematical choices.

## Reproduce from Git

Use GCC 14 with GMP development headers, Python 3.12 with assertions, Bash, GNU tools, Lean 4.15.0, Swift and Cargo. Figures use Matplotlib 3.10.8 and DejaVu Sans. Run here in a repository checkout with the pinned history. The additional scripts reuse the regenerated work directory.

```bash
set -eo pipefail
git fetch origin 1f86809486d83a35fc0c2828353fcb285ba6edd9
build=$(mktemp -d)/build
bash ../force-discovery/build.sh "$build"
export OBL="$build/engine/w/fundamental/rust/target/release/obelisk-lang"
export CORE="$build/finite" LEAN_PATH="$build"
log=$(mktemp)
bash verify.sh | tee "$log"
export OUT=$(head -1 "$log")
bash extra.sh
bash figure.sh
```

[verify.sh](verify.sh) checks the manifest, replays historical preparation and all three six-turn discovery rounds, then reconstructs the exact comparison and paid controller. [extra.sh](extra.sh) checks the independent Lean exclusions, native minimum conflicts and the intermediate seven-turn optimum. [figure.sh](figure.sh) regenerates the forced-action table and both figure formats. Logs report axioms of the Lean checks, including Lean.ofReduceBool. The lower search is C++/GMP and the completeness proof is mathematical. No end-to-end Lean verification or measurement on a physical instrument is claimed.
