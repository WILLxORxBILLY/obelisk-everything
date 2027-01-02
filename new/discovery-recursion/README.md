# Reducibility · optimal adaptive acquisition and recursive compression

Session **reducibility** · research/force-discovery-d92abba · [Prior result](../discovery-uniform/README.md) · [Original logic and physical assumptions](ROOTS.md) · [Cross-session handoff](HANDOFF.md) · [Costs](bill.json)

## How many readings does Obelisk need?

**19 in the worst case, 11.5 on average under uniform weights.** On the [4,320 signed states](STATE.md), one policy simultaneously reaches both lower bounds with exact coefficient access. A fixed panel needs [37 or 38 readings](FIXED.md). The proof charges each missing distinction to a unique neighbor and each unknown sign to an independent hit. The [executable search](identify.py) recovers four balanced scans directly from the native columns. It uses a supplied disjoint-cover strategy and breaks ties by depth and then axis number. The three-turn limit applies to each location. The bank must stay stable through the reads.

In the rank-r extension with all locations available, any fixed panel needs at least r(2^(r−1)+1) readings, while the adaptive upper bound is 10·2^(r−3)+3−r for r ≥ 4. Thus the advantage grows without bound even with the same individual observations. This is a decision-tree result. It does not price a physical source or a noisy experiment.

![Exact adaptive acquisition](states.png)

## Recursive compression

**For the December 20 two-arm problem we can now give the minimum product count for every a ≥ b ≥ c ≥ 1 with b ≤ 3c.** A state occupies one of two binary coordinate spaces of dimensions a and b with only the origin in common. The encoder may use any shared Boolean circuit and an arbitrary decoder. At width a+c and positive saving s=b−c, the minimum number of binary changes is

    floor(s / 2) + 1.

At s=0 it is zero. The earlier proof bounded the saving by 2k−1. The new [construction and proof](CASCADE.md) reach it for arbitrarily long chains at b=3k−1,c=k. The [historical source](../../4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-revised-20261220/gates.md) had a two-gate block and reported that its attempted recursion lost a state.

The working rule keeps only unresolved cross-arm pairs in the proof. When two earlier flags still match, two alternating parities of raw coordinates carry the last needed distinction. One final product makes equality imply zero history. [Lean](ChainFlag.lean) proves this induction for arbitrary length. [Native port execution](turns/Turns.obl) compiles all eleven output coordinates of the eight-by-eight example directly into terms over a positive pair.

![Recursive theorem and product counts](width.png)

## A complete controller sender and a converse for the other direction

* [Fifteen-product construction](JOINT.md) · Eight bits cover 231 live keys and 793 inactive inputs on the full cube. Four bits remain affine, the universal maximum. All inactive words share high nibble zero. The 16 vacant labels reserved for them are necessary when four parities remain. The chart reuses the comparator's intermediate borrow wires. With a [seven-affine live chart](GUARD.md) the same staged architecture costs exactly sixteen. Stripping that condition saves one change and spends five XORs.
* [Inverse obstruction](INVERSE.md) · Blueprint asked whether a second sender product allows a cubic inverse on the live keys. **No.** Even with two arbitrary additional bits after six affine readings, degree four is necessary and attained. Every last candidate has an eight-cell contradiction independent of labelling. The inverse question with three products remains open.
* [Exact stopping point](../discovery-uniform/PACKING.md) · The unrestricted full-domain encoder still costs between six and fifteen. At six, only two affine bits are forced. The parallel-block proof used three. The 15-product converse relies on the height bank, a fixed six-stage borrow chain and explicitly masked outputs. It cannot exclude a circuit that computes validity implicitly. For the two-arm law the remaining region starts at b=3c+1. Closing it requires handling arbitrary reassignment of output coordinates.

![Controller allocation and measured execution](address.png)

## Verification

Both lower-product encoders lost their paired CPU comparisons. The [detached replay](repeat/README.md) records the independent checkout, measurements and limits. [Ledger](ledger/) contains child-process timings. [Benchmark](price.py) compares 64 independent lanes of encoding only. It is a different workload from the prior sequential 77-bit reply timings.

To reproduce use an existing research checkout with history and the [pinned engine build](../force-discovery/build.sh). Run from the repository root on Linux x86-64 with CPython 3.12.14, Lean 4.15.0, GCC and g++ 14.2, Cargo, Swift, NumPy 2.3.5, Matplotlib 3.10.8, DejaVu Sans, GNU nm and taskset. Enable assertions. The build needs the historical Git objects. The research run uses a prepared build.

```bash
git fetch origin 1f86809486d83a35fc0c2828353fcb285ba6edd9
cd new/discovery-recursion
build=$(mktemp -d)/build
bash ../force-discovery/build.sh "$build"
bash verify.sh "$build"
python3 -B bill.py | diff -u bill.json -
```

[Replay](verify.sh) prints the scratch path, regenerates demand from source, checks Lean axiom logs, native and Swift outputs, all three large enumerations, deterministic chart search, failed controls, generated C and plotting hashes. The separately measured samples remain in scratch. [Charge](Charge.log) is axiom-free, [ChainFlag](ChainFlag.log) reports propext. [Reading cost](ReadCost.lean) verifies the injection and arithmetic components using propext and Quot.sound. No sorry. The degree proof and circuit correspondence are written mathematics. The finite exhaustion and benchmark are executable evidence. Neither a general complexity-class separation nor physical actuation is established.
