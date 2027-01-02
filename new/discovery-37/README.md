# Exact fixed acquisition on the 4,320-state Obelisk bank

**The minimum is 38 readings.** This settles [the earlier interval](../discovery-recursion/FIXED.md). Even a fixed panel using arbitrary turn depth, with all 135 singular axes and any decoder, fails at 37. A [fresh 38-reading panel](native/deployment.json) succeeds with each location at most three native turns away. The [adaptive optimum](../discovery-recursion/STATE.md) is 19 worst case and 11.5 under uniform weights. The exact worst-case fixed/adaptive ratio is therefore two.

Each reading asks for one exact signed coefficient, including absence, of the same stable state. The identity of the state must survive the record. Repeated readings in a fixed list cannot help. Affine combinations of different scalar observations, extra side information, physical source preparation and noisy experiments require separate models.

![Obstruction matrices and loss on removing one axis](plate.png)

## Why the last reading cannot be removed

1. [The forced pencil](PENCIL.md). Test the record on each family of sixteen sign assignments. Every support needs four independent hits. At 37 there are only thirty extra incidences. One local counting identity forces all thirty onto the supports through one axis.
2. [The exclusion](EXCLUSION.md). When that axis is selected, deleting it gives the already excluded 36. Otherwise the five hits on each exceptional support must contain one of two kinds of circuits. Counting alone still permits 4,832 normalized leaves. Every leaf has a [pair of conflicting answers](pairs.bin) with equal records.
3. [Independent check](AUDIT.md). Rebuild the bank from the ten cases, eight turns and signed word rule. Test all local five-subsets without initially classifying circuits. The actual turn permutations reduce 6,720 projected panels to two classes. Only two internal assignments up to symmetry require a final extension test.
4. [Terminal proof](TERMINAL.md). For each of these assignments, selected state pairs force exactly one reading from certain subsets of the remaining axes. Only 21 and 22 pairs are required. [Lean](Fibre.lean) checks both contradictions without axioms. The geometric reduction and finite searches are written and executable proofs outside Lean.
5. [Native replay and fresh upper bound](NATIVE.md). Search the original sign differences, verify all transcripts with covers and rerun 38 deletion controls. Each deletion loses either 192 or 240 distinct records. Native force and derive also check the negative witnesses on the choice of panel.

The analytical step uses only the fibre test and the incidence geometry of the bank. The historical cases, stable exact access, identity demand and unit query price are commitments. The geometry comes from a chosen signed lift. The proof uses conventional binary linear algebra, graph incidence counting, group actions, constraint propagation and exact cover. The search heuristics, branch order, choice to minimize certificates and cost metric are supplied and charged. A claim of a uniquely compelled search strategy or a physical speedup would go beyond these results.

## Replay

Use the repository with history, CPython 3.12.14 with assertions, GCC 14.2, Lean 4.15.0 including cadical, Bash, GNU coreutils, and Matplotlib 3.10.8 with DejaVu Sans. Reuse the [pinned language binary](../force-discovery/build.sh) or build with the additional Cargo and Swift dependencies. The research run used a prepared binary with SHA-256 7718fc9b834887f5e7f4af51fbc7f74be44d0f1d3332718e3372a8d576dd87e5.

```bash
git fetch origin 1f86809486d83a35fc0c2828353fcb285ba6edd9
cd new/discovery-37
build=$(mktemp -d)/build
bash ../force-discovery/build.sh "$build"
export OBL="$build/engine/w/fundamental/rust/target/release/obelisk-lang"
bash verify.sh
python3 -B bill.py | diff -u bill.json -
```

[Verifier](verify.sh) uses a fresh temporary directory. It checks the manifest, normalizes the two original sources using the [previously audited compatibility pass](../discovery-recursion/replay_port.py), reruns 2,426 original judgments and compares their receipts. It rebuilds the bank and both exclusions, extracts the obstruction pairs, regenerates and checks both Lean encodings, runs the native checks and upper-bound discovery, and compares the visualization and manifest again. [Ledger](ledger/) · [Measured bill](bill.json) · [Resource details and handoff](REPEAT.md).
