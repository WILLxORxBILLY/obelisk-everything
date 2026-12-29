# Five shared triangles, opposite intrinsic bits

[Sync.obl](Sync.obl) uses the complete five-name start A through E. Two-letter entries denote positive products. The seed XOR column lists the names left with odd multiplicity. The experiment evaluates the same ordered construction on two lists of roles. A step belongs to both histories if it fires on both lists.

| Position | 0 | 1 | 2 | 3 | 4 | Seed XOR | Positive pairs | Intrinsic bit |
|---|---|---|---|---|---|---|---:|---:|
| L | A | B | C | D | E | ABCDE | 10 | 1 |
| R | A | AB | BC | CD | D | empty | 5 | 0 |

Each list has five distinct meanings. L has every edge. R has exactly the five cyclic edges, including the last-to-first edge. Both lists are connected and their formal totals are silent against all five seeds. Here the [intrinsic bit](../../access/RELATIONS.md) is the parity of five plus the number of positive pairs. The native calculation checks that formula. [SyncRows.lean](SyncRows.lean) also verifies the same answers for every one of the 16 extra markings, the odd cuts of this [five-name start](../../access/native/README.md).

## Exact common positive closure

Write $z_i$ for a pair of entries in the same position above, and $w_i$ for the paired product of $z_i$ and $z_{i+1}$, with indices modulo five.

| Product | 0 | 1 | 2 | 3 | 4 |
|---|---|---|---|---|---|
| L | AB | BC | CD | DE | EA |
| R | B | AC | BD | C | AD |

These ten pairs of meanings exhaust the common positive constructions. The five original pairs are given, and the five products have explicit witnesses. Lean checks every ordered pair of these ten for closure. The only shared positive edges join distinct vertices within a triangle $\{z_i,z_{i+1},w_i\}$. Each positive edge gives the third vertex. Thus after forming $w_i$, combining it with either parent regenerates the other parent's **meaning**. This local cycle can be repeated. The calculation does not identify the resulting ordered trees or impose any scheduling condition.

Of the 45 distinct unordered pairs, 15 are shared positives, 10 fire only on L, 15 only on R and five are silent on both. Two short witnesses make the distinction explicit.

* $z_0,z_2$ compare as A with C on L and A with BC on R. Only L fires.
* $w_0,w_2$ compare as AB with CD on L and B with BD on R. Only R fires. Both inputs are available from common steps.

## What the tests separate

The native `j` columns take the Boolean conjunction of the two comparison answers to **check** common availability across the two experiments. This is bookkeeping outside the individual histories. The original five roles already give different joint signatures for each of the ten possible paired meanings. For $z_i$ the positive positions are its two cyclic neighbours. For $w_i$ they are its two parents. Those are all ten two-element subsets. Each projection to one side is injective as well.

These tests separate paired meanings. An observer seeing only the common successful constructions receives none of the missing edges as a failed comparison. In particular the positive loop and the one-sided tests answer different questions.

## Replay

Use Lean 4.36.0 on PATH, a directory containing the archived `ForceDictionary.olean`, and the archived Rust executable.

```sh
python3 -IB -u sync.py /path/to/kernel-directory /path/to/obelisk-lang | diff -u sync.log -
```

The [log](sync.log) records 32 satisfied judgments and 32 single reversals rejected at their changed indices. Raw `certify` exits 2 on the missing `StandardComplexity` module. The [shared runner](../../six/native/replay.py) removes only that unused import and checks the [certificate](Sync.cert.lean) and the bridge. Their 45 and 4 axiom reports have standard dependencies or none. The [Python audit](sync.py) independently closes the paired start and checks the counts and signatures.
