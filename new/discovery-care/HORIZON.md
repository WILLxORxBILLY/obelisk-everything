# The exact two-request feedback question

[Driver](horizon.py) · [Classification and witnesses](horizon/classification.json) · [Rust checks](horizon/Observe.obl) · [Swift minimum](horizon/repair.json)

Consider a pair of requests available together. Preserve the full two 64-bit replies, but separate the information needed to start the next pair from the information needed to finish these replies. Use only the [raw relation](../discovery-marker/machine/raw.bin) for the construction.

Two command words are equivalent for feedback when their final keys agree at **all** initial keys. Their functions are the coarsest possible such record. Any sufficient record is constant only on subsets of these classes. Eight raw commands induce seven single-step maps. The 64 pairs induce **42 feedback maps** and **48 full two-response maps**. The 793 inactive keys stay fixed and emit the same key for every request. The active 231 form a closed set. The byte indices used in the tables are only an internal representation.

## Exactly five starting keys identify the map

Allow a test to observe the destination from one chosen starting key. For each test form a mask of all pairs of different feedback classes that collide on that test. A collection of tests suffices exactly when the intersection of their masks is empty. Retain one representative of each mask and discard supersets of other masks. Any discarded test can be replaced by a retained one without losing a distinction. There are 80 different masks and 76 minimal ones. Exhaustion of the 76, 2850, 70300 and 1282975 subsets of sizes one through four rules out each smaller positive cardinality. Zero tests cannot separate 42 classes. **3, 5, 11, 13, 137** are sufficient initial keys. Native covers checks the witness and each individual omission. The full minimality check uses the integer masks.

## One derived bit, two raw pins

Commands (0,6) and (6,0) always land at the same key. Starting at 5 both land at 11 but their two replies differ. Thus a feedback map alone cannot preserve the answers. Six classes split in two. The additional bit asking whether the **first command is idle** suffices globally. The generator finds the two idle codes as the only single maps commuting with all commands on this instance. The result is checked by class equality and native covers. One bit is necessary and sufficient when any derived binary probe is allowed. Its computation is real work.

If probes must be individual bits of the original six-pin word 8a+b, **two are necessary and sufficient**. Native Swift and exhaustive enumeration find exactly two minimum subsets, positions {2,4} and {4,5}, with position 0 least significant. Native Rust refutes each singleton. The first witness uses the two commands' high bits. The second reads both high bits of the first command. In this instance (4,4) and (4,6) even agree as full response maps. The second marker offer is denied after either acceptance or denial of the first.

These are global command classes. Recording only one actual destination for a known start raises another problem. Neither five observations nor the global repair bit is needed at runtime when both original commands remain available.

```bash
tmp=$(mktemp -d)
PYTHONPATH=../discovery-speed:../discovery-compact OUT="$tmp" python3 -B horizon.py ../discovery-marker/machine/raw.bin
diff -r horizon "$tmp"
```

CPython 3.12.14, exit 0, with the [pinned Swift and Rust exports](EXECUTION.md). The generated tables use the memory model and do not enter the table-free 185-product circuit.
