# Replay from this directory

Use Lean 4.36.0 (611c117), CPython 3.12.14 with assertions on, Rust and Cargo 1.90.0. The Lean source imports only Std. The Rust runtime is an isolated build of the collected interpreter with the collected replacement for its core dependency. Both source tree IDs are checked by the [build script](build-native.sh). This is the scope of “native” here.

```sh
lean Origin.lean
python3 experiment.py
bash build-native.sh /workspace/scratch/build
export B=/workspace/scratch/build/w/fundamental/rust/target/debug/obelisk-lang
python3 native.py Plane.obl
```

For replay change both instances of the build path to a fresh absolute directory. The script and [judgment checker](native.py) are copied from [observer composition](https://github.com/WILLxORxBILLY/obelisk-everything/tree/523c021b1063e67dc1f5059dcda744e681500912/new/observer-composition) at `build-native.sh` and `boundary/native.py`. They check source identities and reverse every judgment individually.

All commands above exited zero after the corrections in the [journal](JOURNAL.md). [Origin.lean results](evidence/origin.txt) include the complete axiom printouts for the main equivalence, uniqueness and two-turn proof. No admitted theorem or custom axiom. [Enumeration](evidence/experiment.txt) generates assignments directly, groups them by readings and compares projection sizes, collisions and counts. It covers all proper reference subspaces with every graph at rank two through four slots and rank four at two and three slots, plus the specified four-slot record at rank four. The examples use adjacent paired bit coordinates. [Plane replay](evidence/plane.txt) checks 11 judgments, with each negative control individually returning exit 2. General finite-dimensional arguments in the reports remain paper proofs unless explicitly matched to a Lean declaration.

## Relative comparisons and populations

```sh
lean Pair.lean
python3 populations.py
python3 native.py Cleavage.obl
```

All three exited zero. [Lean](evidence/pair.txt) checks the general cross term expansion, the integer uniformity equations for two hidden directions, the ordered pair contrast, and the three single-map flips. [Python](evidence/populations.txt) regenerates the native example, the [k=3](evidence/k3.csv) and [k=4](evidence/k4.csv) lists and checks the certificates by enumerating all masks in the given sets and all possible single-fusion tests. It uses a seeded search only to find the displayed witnesses. The check of their properties is exhaustive. The script also compares the eight orientations directly against the ambient four-dimensional table with silent first two coordinates, tests all 64 pairings and exhausts all 6435 nonnegative size-eight populations. [Native](evidence/cleavage.txt) checks 16 judgments and the 16 individual reversals. The native source lists compatible cases. It does not generate the fibre or assert probability statements. The general reconstruction proof is mathematical, with no Lean claim for that theorem.
