# Equal final product, different retained comparisons

[Worlds.obl](Worlds.obl) keeps the original items and both products of two successive active turns, as in [framework step 83][adding]. Each construction is a separate case domain in the same comparison model. The two histories are specified for comparison. This experiment supplies no rule for choosing a pair, admitting a schedule or running all pairs at once.

Use X = XI, Y = ZZ, A = IX and D = ZI as two-wire labels. Here I is zero on a wire. X and Z compare positively on the same wire. Add the two wire comparisons modulo two. Among the four inputs, exactly XY, YA and XD are active.

The target starts at Y. On the left apply X then A. On the right apply A then the crossed actor T_A X. The actor preparation is silent, so T_A X = X and it adds no product. All four target comparisons are positive.

| Construction | First product M | Last product E | B(D,M) | Active unordered pairs |
|---|---|---|---|---|
| Left | X + Y | X + Y + A | 1 | 11 |
| Right | Y + A | X + Y + A | 0 | 10 |

Each retained list X,Y,A,D,M,E has six distinct profiles. Their full comparison matrices differ only at D,M and M,D. Indeed, the two intermediates differ by X + A. This difference is silent to X, Y, A and E, and compares positively with D. The edge count differs by one, so even an arbitrary relabeling cannot identify the two comparison graphs. No sign, counter or extra trace bit is needed. An existing item D can test the retained intermediate directly.

## Verification

The native file constructs both histories with `turn`, checks their endpoint equality and distinct intermediates, uses `perp` on the four seed probes, and checks all six rows of the matrix difference. [WorldRows.lean](WorldRows.lean) recomputes both matrices from the exported case lists with the original dictionary. It verifies the six distinct rows and counts edges by halving the sum of the symmetric, zero-diagonal matrix. [worlds.py](worlds.py) independently compares all entries with the two-wire realization and counts the 15 unordered pairs on each side.

With Lean 4.36.0 on PATH, the directory containing `ForceDictionary.olean` and the archived Rust executable, run

```sh
python3 -IB -u worlds.py /path/to/kernel-directory /path/to/obelisk-lang
```

The [replay log](worlds.log) records all 17 judgments and 17 single reversals checked with the [shared runner](../../six/native/replay.py). Raw `certify` exits 2 on the missing `StandardComplexity` module. Only its unused import is removed. The [certificate](Worlds.cert.lean) and the additional matrix checks pass with 33 and 3 axiom reports, all standard or empty.

[adding]: ../../../../framework-20261223/chain-obl/83_firing_adds.obl
