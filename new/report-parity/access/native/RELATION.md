# Two rosters with the same internal comparisons

[Relation.obl](Relation.obl) uses seven old names A through G. Every pair of distinct seeds compares positively. DE denotes the positive product of D and E. Compare two ordered lists in this same table.

| Roster | First triple | Second triple | XOR of all six seed masks | C coefficient of the XOR |
|---|---|---|---|---:|
| L | A, B, C | DE, DF, DG | ABCDEFG | 1 |
| R | A, B, AB | DE, DF, EF | empty | 0 |

Both internal Gram tables consist of two disjoint positive triples. Within each triple distinct slots compare positively. Comparisons across triples are silent. The native program checks all 36 entries in order. Thus access to these comparisons alone gives identical data for L and R.

Both total masks answer zero at **every** old seed. The all-ones mask has six positive contributions at each seed. The empty mask has none. Consequently a comparison with the total, even by an arbitrary old XOR query, cannot recover the C coefficient. These totals are formal sums of the six entries. There is no claim that a silent pair fires.

## What an old probe can distinguish

D belongs to the original seven names but appears as a standalone entry in neither roster. It answers one at C and zero at AB. The native coverage failure exhibits these two third slots, with identical answers against their respective six roster positions. D also distinguishes the sums of the first triples.

There is another way to obtain the differing total bits when the entries are still accessible. Each entry has one or two occupied seeds. A singleton gives six positive answers and a pair gives two. At least three positives among A,B,D,E therefore identify the singletons. XOR this indicator with the answer at C to recover each entry's C coefficient. The native program computes the coefficient lists, and [RelationRows.lean](RelationRows.lean) verifies their XORs and the corresponding seed masks. This calculation uses observations of the entries before summation.

## All subsets of slots

The bridge checks all 64 choices. Write P for positions 1–3 and Q for positions 4–6. Each table entry below lists every **nonempty** subset whose sum vanishes at that level.

| Level | L | R |
|---|---|---|
| Seven seed coefficients | none | P, Q, P∪Q |
| Answers to all seven old probes | P∪Q | P, Q, P∪Q |
| Answers to the six internal probes | P, Q, P∪Q | P, Q, P∪Q |

The [independent replay](relation.py) counts respectively 64, 32, 16 distinct sums for L and 16, 16, 16 for R. A relation read from internal comparisons can therefore fail as an equality of full rows. A full row equality can in turn fail as an equality of masks.

## Replay

Use Lean 4.36.0 on PATH, the directory containing `ForceDictionary.olean` and the archived Rust executable.

```sh
python3 -IB -u relation.py /path/to/kernel-directory /path/to/obelisk-lang | diff -u relation.log -
```

The [log](relation.log) records 16 judgments and all 16 individual reversals rejected at the changed index. Raw `certify` exits 2 on the missing `StandardComplexity` module. The [shared runner](../../six/native/replay.py) removes just that unused import. It checks the [certificate](Relation.cert.lean) and bridge, with 26 and 5 axiom reports respectively, all standard or empty.
