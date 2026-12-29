# Four equality tests for sixteen projections

[Flags.obl](Flags.obl) starts from the fourteen readings in [Tags](TAGS.md). Keep the meaning in every projection. Choose independently whether to keep the sign S, the first leaf F, X's status as a leaf U, and Y's status as a leaf V. Dropping a leaf distinction identifies that seed with the product having the same meaning, sign and first leaf. Existing identifications from dropping S or F are retained.

The four tests are in the order S,F,U,V. Each pair agrees in meaning and differs in exactly the field shown. Brackets denote an ordered product.

| Test | Rows | First tree | Second tree |
|---|---|---|---|
| S | 2,10 | `[x,y]` | `[x,[x,[x,y]]]` |
| F | 2,11 | `[x,y]` | `[y,[y,[y,x]]]` |
| U | 0,12 | `x` | `[[x,y],[x,[x,y]]]` |
| V | 1,13 | `y` | `[[y,x],[y,[y,x]]]` |

A 1 records **unequal** readings. For each projection the four results reproduce its four choices. Thus four yes-or-no answers distinguish sixteen patterns, and three cannot suffice even adaptively.

## How many readings remain?

Among products there are three meanings, two independent signs if retained and two independent first leaves if retained. Each retained leaf distinction adds one. The size is $3\cdot 2^{S+F}+U+V$.

| S,F | U,V = 00 | 01 | 10 | 11 |
|---|---:|---:|---:|---:|
| 00 | 3 | 4 | 4 | 5 |
| 01 | 6 | 7 | 7 | 8 |
| 10 | 6 | 7 | 7 | 8 |
| 11 | 12 | 13 | 13 | 14 |

## Checks

The native program computes the profiles of all four pairs, compares ordered word signs within each pair of equal meanings, and reads the first leaf and positive root comparison. The two seeds use silent self-pairs for the root column. It verifies that the four differences are disjoint, so XOR combines the selected differences, and checks each of the sixteen results.

[FlagsRows.lean](FlagsRows.lean) imports the [original representative bridge](TagsRows.lean) and the [native export](Flags.cert.lean). It checks the input rows, full signed words and all sixteen answer patterns against the projected readings. It proves the projection commutes with active products and right turns, passes right carrying to the projected readings and computes the distinct sizes. The separate classification argument addresses completeness.

Use Lean 4.36.0 on PATH, the directory containing `ForceDictionary.olean` and the archived Rust executable.

```sh
python3 -IB -u flags.py /path/to/kernel-directory /path/to/obelisk-lang
```

The [log](flags.log) records 24 successful judgments and 24 individual reversals rejected at the changed index. Raw `certify` exits 2 for the missing `StandardComplexity` module. The [shared runner](../../six/native/replay.py) removes only that unused import. It checks the two new files and rebuilds both Tags dependencies in temporary storage. The 58 and 7 new axiom reports have standard dependencies or none.
