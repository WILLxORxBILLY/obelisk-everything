# No eighth turn under the 24-operation cap

The exact minimum penalty is **4.164221077 additional turns per million trials** (rounded). The minimum mean rises from 2.8913224024236546 to **2.8913265666447314**. The [rational certificate](evidence/penalty.json) gives the exact difference before rounding.

[Proof](THEOREM.md) · [Complete tradeoff](FRONTIER.md) · [One-row control](REGULATOR.md) · [Packed policy](evidence/packed.bin) · [Cost](COST.md) · [Handoff](HANDOFF.md) · [Resource ledger](bill.json) · [Replay](verify.sh)

![Two exact segments and the handoff cost decomposition](plate.png)

For each fresh independent uniform member of the 4,320-object signed bank, identify the object exactly and carry the signed frame forward. Every slot reading and joint turn costs one operation including positioning. The historical contract allows 25 operations for the single cold start and 24 on **every** warm trial. The new controller uses at most seven turns even at cold start. Means refer to the limiting stream. A single cold trial contributes zero in that limit.

## Why the penalty is positive

The [previous law](../discovery-tail/LAW.md) forces eight turns on 7.6480651453 trials per million at the unrestricted minimum mean. The new tree changes two warm templates. At the original starting frequencies, these changes **save** 1.884618 turns per million immediately. They deliver less favorable starting frames to later trials, costing 6.048839 turns per million in future movement. [Two independent stationary identities](evidence/penalty.log) give the same net cost.

The minimum has two certificates. [Hard limits](THEOREM.md) enforce remaining turns and operations separately on the late branch. [Two supporting prices](FRONTIER.md) allow all turn counts that fit the joint budget and charge once on reaching eight. They prove the entire achievable lower boundary. Even relaxing the hard ban to zero long-run frequency gives exactly the same minimum. A [deterministic counter](REGULATOR.md) realizes each rational interpolation by changing one row, with bounded cumulative expected error.

## From the original words to the controller

1. [Recover the archived .obl models](../discovery-recursion/replay_port.py) and [regenerate the bank](../discovery-37/roots.py) from ten case witnesses. The eight comparison actors change a grade x by adding the actor a exactly when B(a,x) holds. Otherness closes the commuting supports. The charge and ordered product fix the sign transport. Each of 270 supports has 16 sign extensions.
2. [Enumerate actual frames](../discovery-internal/STREAM.md). Covering the adverse path leaves 4,104 candidates in 89 warm orbits. [Keep possible deferred readings](../discovery-exact/CUT.md) in the lower comparison. The exact calculation certifies all 89 rows and [attains them](evidence/plan.txt).
3. [Run original minimum repair](../discovery-exact/repair.py) on 267 prefix tables. The native language checks coverage, single deletions, force and derive with other and change. [The probes](evidence/probes) replace 37 draft choices in [the constructor](policy.cpp). The same machinery [derives a two-comparison selector](selector/Toll.obl) for risk prices. The instrument, independent uniform demand, additive costs, Bellman search and choice of comparisons are supplied. The original words alone do not specify these choices.
4. [Lean](evidence/Budget.log) checks the finite template budgets and closure, row balances, subtraction and negative controls with native_decide. [The signed audit](evidence/signed.log) checks 17,733,600 cases. [The packed test](evidence/physical.log) checks 18,662,400 identifications and rejects the missing-sign control. The exhaustive lower searches use C++ and GMP with a mathematical completeness argument outside Lean.

## Reproduce

Use a checkout with the pinned history, GCC 14, GMP development headers, Python 3.12 with assertions enabled, Lean 4.15.0, Swift, Cargo, GNU tools and Bash. The figure uses Matplotlib 3.10.8 and DejaVu Sans. Run here. Use PARALLEL=1 for simultaneous supporting-price runs on a 16 GiB machine. The default executes them serially.

```bash
git fetch origin 1f86809486d83a35fc0c2828353fcb285ba6edd9
build=$(mktemp -d)/build
bash ../force-discovery/build.sh "$build"
export OBL="$build/engine/w/fundamental/rust/target/release/obelisk-lang"
export CORE="$build/finite" LEAN_PATH="$build"
bash verify.sh
bash extra.sh
export OUT=$(mktemp -d)
python3 -B plot.py
cmp plate.png "$OUT/plate.png"
cmp plate.svg "$OUT/plate.svg"
```

The default verification includes both discovery rounds, using the earlier unrestricted prices as a starting point. DISCOVER=0 uses the first witness and final prices as hints. Both modes rerun the lower proof and the native repairs. [The manifest](SHA256SUMS) covers this directory except itself. Historical dependencies are pinned by Git. Timing samples vary.

## Remote verification

A separate GitHub checkout at b76e0c16 ran the [full discovery replay](evidence/remote.log) with PARALLEL=1 in 222.48 seconds. The checkout at 2265ef90 then [recomputed the regulator and figure](evidence/remoteExtra.log) and compared both PNG and SVG bytes. Later changes add documentation and receipts. The [recorded totals](bill.json) include both replays. The checkout used the existing pinned historical engine builds.
